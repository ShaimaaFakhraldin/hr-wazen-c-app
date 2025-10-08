import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/settings/data/models/faq_model.dart';
import 'package:hr_wazen/features/settings/data/repository/settings_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetFaqUseCase {
  const GetFaqUseCase(this._settingsRepository);

  final SettingsRepository _settingsRepository;

  Future<Either<AppExceptions, FaqModel>> execute(
      String type,
      ) {
    return _settingsRepository.getFaqData(type);
  }
}