import 'package:hr_wazen/features/owner/owner_reports/data/models/document_form.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';

@injectable
class ChangeDocumentStatusUseCase {
  ChangeDocumentStatusUseCase(this._repository);

  final OwnerReportsRepository _repository;

  Future<Either<AppExceptions, ApiResponse<dynamic>>> execute({
    required DocumentForm documentFormModel,
  }) {
    return _repository.changeDocumentStatus(documentFormModel);
  }
}
