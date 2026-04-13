import 'package:freezed_annotation/freezed_annotation.dart';

part 'contact_us_state.freezed.dart';

@freezed
abstract class ContactUsState with _$ContactUsState {
  const factory ContactUsState.initial() = _Initial;
}
