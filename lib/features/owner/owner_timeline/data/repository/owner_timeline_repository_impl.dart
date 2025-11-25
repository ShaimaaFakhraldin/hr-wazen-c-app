import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/financial_summary_entity.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/remote/source/owner_timeline_source.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/repository/owner_timeline_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: OwnerTimelineRepository)
class OwnerTimelineRepositoryImpl implements OwnerTimelineRepository {
  OwnerTimelineRepositoryImpl(this._ownerTimelineSource);

  final OwnerTimelineSource _ownerTimelineSource;

  @override
  Future<Either<AppExceptions, FinancialSummaryEntity>> getOwnerFinancialSummary()async {
    try {
      final response = await _ownerTimelineSource
          .getOwnerFinancialSummary(
      );
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }

}
