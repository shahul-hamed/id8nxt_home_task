import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../domain/visit.dart';
import '../domain/sync.dart';
import '../data/camera.dart';
import 'state.dart';

class VisitsBloc extends Bloc<Load, ViewState> {
  VisitsBloc(Journal db) : super(const ViewState()) {
    on<Load>(
      (_, emit) => emit.forEach(
        db.today(),
        onData: (rows) => ViewState(entries: rows),
        onError: (_, _) => const ViewState(error: 'Could not load visits'),
      ),
    );
    add(const Load());
  }
}

class LogVisitBloc extends Bloc<ActionEvent, ViewState> {
  LogVisitBloc(this.db, this.camera, {Photos? recovered})
    : super(ViewState(photos: recovered)) {
    on<Remove>((_, emit) => emit(const ViewState()));
    on<Pick>((event, emit) async {
      if (state.busy) return;
      emit(state.copyWith(busy: true, error: null));
      try {
        final images = await camera.pick(event.camera);
        emit(ViewState(photos: images ?? state.photos));
      } catch (_) {
        emit(
          state.copyWith(
            busy: false,
            error:
                'Could not open photo. Check permissions or try another image.',
          ),
        );
      }
    });
    on<Submit>((e, emit) async {
      if (state.busy || state.saved || e.shop.trim().isEmpty) {
        return;
      }
      emit(state.copyWith(busy: true, error: null));
      try {
        await db.save(
          Visit(
            id: const Uuid().v4(),
            shop: e.shop.trim(),
            outcome: e.outcome,
            note: e.note.trim(),
            created: DateTime.now().millisecondsSinceEpoch,
          ),
          state.photos,
        );
        emit(state.copyWith(saved: true, busy: false));
      } catch (_) {
        emit(
          state.copyWith(
            busy: false,
            error:
                'Visit was not saved. Check available storage and try again.',
          ),
        );
      }
    });
  }
  final Journal db;
  final Camera camera;
}

class SyncBloc extends Bloc<ActionEvent, ViewState> {
  Timer? timer;
  SyncBloc(SyncService service, bool online)
    : super(ViewState(online: online)) {
    on<Network>((e, emit) {
      emit(state.copyWith(online: e.online));
      if (e.online) {
        add(const Sync());
      } else {
        timer?.cancel();
      }
    });
    on<Sync>((e, emit) async {
      if (!state.online) return;
      timer?.cancel();
      emit(state.copyWith(busy: true, error: null));
      Duration? next;
      try {
        await service.journal.recover();
        next = await service.run(
          online: () => state.online,
          manual: e.manual,
          id: e.id,
        );
        emit(state.copyWith(busy: false));
      } catch (_) {
        next = const Duration(seconds: 10);
        emit(
          state.copyWith(
            busy: false,
            error: 'Sync interrupted. Retrying soon.',
          ),
        );
      }
      if (!isClosed && state.online && next != null) {
        timer = Timer(next, () => add(const Sync()));
      }
    }, transformer: (events, mapper) => events.asyncExpand(mapper));
    add(const Sync());
  }
  @override
  Future<void> close() {
    timer?.cancel();
    return super.close();
  }
}
