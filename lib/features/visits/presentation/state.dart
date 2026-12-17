import 'package:freezed_annotation/freezed_annotation.dart';
import '../domain/visit.dart';
part 'state.freezed.dart';

@freezed
sealed class ActionEvent with _$ActionEvent {
  const factory ActionEvent.load() = Load;
  const factory ActionEvent.pick(bool camera) = Pick;
  const factory ActionEvent.remove() = Remove;
  const factory ActionEvent.submit(String shop, Outcome outcome, String note) =
      Submit;
  const factory ActionEvent.sync({String? id, @Default(false) bool manual}) =
      Sync;
  const factory ActionEvent.network(bool online) = Network;
}

@freezed
abstract class ViewState with _$ViewState {
  const factory ViewState({
    List<Entry>? entries,
    Photos? photos,
    @Default(false) bool busy,
    @Default(false) bool saved,
    @Default(true) bool online,
    String? error,
  }) = _ViewState;
}
