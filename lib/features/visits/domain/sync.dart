import 'dart:math';
import 'visit.dart';

class SyncService {
  SyncService(this.journal, this.gateway, {this.now = DateTime.now});
  final Journal journal;
  final Gateway gateway;
  final DateTime Function() now;
  int get stamp => now().millisecondsSinceEpoch;
  static Duration delay(int retries) =>
      Duration(seconds: min(300, 5 << min(6, retries)));
  // The application SyncBloc serializes these passes.
  Future<Duration?> run({
    bool manual = false,
    String? id,
    required bool Function() online,
  }) async {
    int? wake;
    void schedule(int due) => wake = min(wake ?? due, due);
    for (final v in await journal.queue()) {
      if (!online()) break;
      final force = manual && (id == null || id == v.id);
      if (!force && v.status == Status.failed && v.due == null) continue;
      if (!force && (v.due ?? 0) > stamp) {
        schedule(v.due!);
        continue;
      }
      await journal.update(v.copyWith(status: Status.syncing));
      Visit result;
      try {
        await gateway.upload(v, await journal.photo(v.id));
        result = v.copyWith(
          status: Status.synced,
          synced: stamp,
          error: null,
          due: null,
        );
      } catch (e) {
        final failure =
            e is UploadError ? e : const UploadError('Upload interrupted');
        final due =
            failure.permanent
                ? null
                : stamp +
                    max<int>(
                      delay(v.retries).inMilliseconds,
                      failure.wait?.inMilliseconds ?? 0,
                    );
        if (due != null) schedule(due);
        result = v.copyWith(
          status: Status.failed,
          due: due,
          retries: v.retries + 1,
          error: failure.message,
        );
      }
      await journal.update(result);
    }
    return wake == null ? null : Duration(milliseconds: max(0, wake! - stamp));
  }
}
