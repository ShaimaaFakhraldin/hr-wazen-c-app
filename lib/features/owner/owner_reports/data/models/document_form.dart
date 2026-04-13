import 'package:freezed_annotation/freezed_annotation.dart';

part 'document_form.freezed.dart';

part 'document_form.g.dart';

@freezed
abstract class DocumentForm with _$DocumentForm {
  const factory DocumentForm({
    int? id,
    String? action,
  }) = _DocumentForm;

  factory DocumentForm.fromJson(Map<String, dynamic> json) =>
      _$DocumentFormFromJson(json);
}
