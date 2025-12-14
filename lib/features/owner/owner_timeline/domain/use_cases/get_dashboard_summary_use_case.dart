import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/owner/owner_timeline/owner_timeline.dart';

import 'package:injectable/injectable.dart';

@injectable
class GetDashboardSummaryUseCase {
  const GetDashboardSummaryUseCase(this._ownerTimelineRepository);

  final OwnerTimelineRepository _ownerTimelineRepository;

  Future<Either<AppExceptions, DashboardSummary>> execute(
      String date ) {

    return _ownerTimelineRepository.getOwnerDashBoardSummary(date);
  }
}