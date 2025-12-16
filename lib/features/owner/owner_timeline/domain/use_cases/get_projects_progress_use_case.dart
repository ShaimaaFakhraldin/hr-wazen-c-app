import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/owner/employees/data/models/attendence_rate_model.dart';
import 'package:hr_wazen/features/owner/employees/data/models/owner_employees_entity.dart';
import 'package:hr_wazen/features/owner/employees/data/repository/owner_employee_repository.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/active_closed_projects_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/financial_summary_entity.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/projects_progress_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/repository/owner_timeline_repository.dart';
import 'package:hr_wazen/features/reports_details/data/model/financial_details.dart';
import 'package:hr_wazen/features/reports_details/data/repository/report_details_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetProjectsProgressUseCase {
  const GetProjectsProgressUseCase(this._ownerTimelineRepository);

  final OwnerTimelineRepository _ownerTimelineRepository;

  Future<Either<AppExceptions, ProjectsProgressModel>> execute(
      ) {
    return _ownerTimelineRepository.getProjectsProgress();
  }
}