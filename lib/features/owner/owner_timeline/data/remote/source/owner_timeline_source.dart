
import 'package:hr_wazen/features/owner/owner_timeline/owner_timeline.dart';

abstract class OwnerTimelineSource {
  Future<FinancialSummaryEntity> getOwnerFinancialSummary();
  Future<DashboardSummary> getOwnerDashBoardSummary(String date);
  Future<ActiveClosedProjectsModel>getActiveClosedProjects();
  Future<ProjectsProgressModel>getProjectsProgress();

}
