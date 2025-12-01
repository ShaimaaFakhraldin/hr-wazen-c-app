import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/owner/owner_timeline/owner_timeline.dart';

abstract class OwnerTimelineRepository {


  Future<Either<AppExceptions, FinancialSummaryEntity>> getOwnerFinancialSummary(
      );
}
