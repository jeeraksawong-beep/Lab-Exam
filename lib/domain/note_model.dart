import 'package:freezed_annotation/freezed_annotation.dart';

part 'note_model.freezed.dart';

@freezed
abstract class Note with _$Note {
  const factory Note({
    int? id,
    required String title,
    required String content,
    String? aiSummary,
  }) = _Note;
}