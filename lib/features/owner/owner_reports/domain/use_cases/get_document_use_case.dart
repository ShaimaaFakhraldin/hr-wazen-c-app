import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/document_model.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/owner_pagination_request.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/repository/owner_reports_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetDocumentUseCase {
  GetDocumentUseCase(this._repository);

  final OwnerReportsRepository _repository;

  Future<Either<AppExceptions,DocumentModel>> execute(OwnerPaginationRequest documentModel) {
    return _repository.getOwnerDocument(documentModel);
  }
}
