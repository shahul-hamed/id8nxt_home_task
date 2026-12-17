import 'dart:typed_data';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'visit.freezed.dart';
part 'visit.g.dart';

enum Outcome {
  order('Order placed'),
  interested('Interested'),
  followUp('Follow-up required'),
  declined('Not interested'),
  closed('Shop closed'),
  other('Other');

  const Outcome(this.label);
  final String label;
}

enum Status { pending, syncing, synced, failed }

@freezed
abstract class Visit with _$Visit {
  const factory Visit({
    required String id,
    required String shop,
    required Outcome outcome,
    required String note,
    required int created,
    @Default(Status.pending) Status status,
    @Default(0) int retries,
    int? due,
    String? error,
    int? synced,
  }) = _Visit;
  factory Visit.fromJson(Map<String, dynamic> json) => _$VisitFromJson(json);
}

typedef Photos = ({Uint8List image, Uint8List thumb});
typedef Entry = ({Visit visit, Uint8List? thumb});

abstract interface class Journal {
  Future<void> save(Visit visit, Photos? photos);
  Stream<List<Entry>> today();
  Future<Uint8List?> photo(String id);
  Future<void> recover();
  Future<List<Visit>> queue();
  Future<void> update(Visit visit);
}

abstract interface class Gateway {
  Future<void> upload(Visit visit, Uint8List? photo);
}

class UploadError implements Exception {
  const UploadError(this.message, {this.permanent = false, this.wait});
  final String message;
  final bool permanent;
  final Duration? wait;
}
