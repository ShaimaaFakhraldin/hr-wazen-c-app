
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/settings/data/models/faq_model.dart';
part 'faq_state.freezed.dart';
@freezed
sealed class FaqState with _$FaqState {
  const factory FaqState.initial() = _Initial;
  const factory FaqState.loading() = _Loading;
  const factory FaqState.error(String? error) = _Error;
  const factory FaqState.loadData(List<FaqModelData> faqModel) = _LoadData;
}
