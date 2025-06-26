import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'language_state.freezed.dart';

@freezed
abstract class LanguageState with _$LanguageState {
  const factory LanguageState.initial() = _Initial;

  const factory LanguageState.languageChanged(Locale language) =
      _LanguageChanged;

  const factory LanguageState.successSaveLanguage() = _SuccessSaveLanguage;
}
