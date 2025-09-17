part of 'reports_scene.dart';

class ReportsSceneContent extends StatelessWidget {
  const ReportsSceneContent({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: context.surface,
      appBar: const CustomAppBar(
        name: 'Employee',
        job: 'Mobile Developer',
      ),
      body: MainBody(
        header: Container(
          height: context.screenHeight < 750
              ? context.screenHeight * .3
              : context.screenHeight * .24,
          margin: const EdgeInsets.only(bottom: 10),
          child: BlocBuilder<ReportsCubit, ReportsState>(
            builder: (context, state) {
              return GridView.count(
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                crossAxisCount: 3,
                mainAxisSpacing: 14,
                crossAxisSpacing: 22,
                childAspectRatio: 1.3,
                children:
                [
                  l10n.attendance,
                  l10n.permissions,
                  l10n.holidays,
                  l10n.finance,
                  l10n.overTime,
                  l10n.files,
                ].map((title) {
                  return DashboardItem(
                    title: title,
                    isSelected:
                    context
                        .read<ReportsCubit>()
                        .selectedItem == title,
                    onTap: () {
                      context.read<ReportsCubit>().fetchByItem(
                        context,
                        title,
                      );
                    },
                  );
                }).toList(),
              );
            },
          ),
        ),
        mainView: PageContainer(
          verticalPadding: 0,
          child:
          //// change ui
          BlocBuilder<ReportsCubit, ReportsState>(
            builder: (context, state) {
              return state.when(
                initial: () =>
                const Center(child: CircularProgressIndicator()),
                attendanceLoaded: (data) =>
                    _buildBottomContent(context, l10n.attendance, data),

                holidaysLoaded: (data) =>
                    _buildBottomContent(context, l10n.holidays, data),
                filesLoaded: (data) =>
                    _buildBottomContent(context, l10n.files, data),
                financeLoaded: (data) =>
                    _buildBottomContent(context, l10n.finance, data),
                overTimeLoaded: (data) =>
                    _buildBottomContent(context, l10n.overTime, data),
                permissionsLoaded: (data) =>
                    _buildBottomContent(
                      context,
                      l10n.permissions,
                      data,
                    ),
                loading: () =>
                    _buildBottomContent(
                      context,
                      l10n.attendance,
                      ReportsData.getReportsData(),
                    ),
                error: (String message) => const Center(),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildBottomContent<T>(BuildContext context,
      String selectedItem,
      List<T> data,) {
    final l10n = context.l10n;
    if (selectedItem == l10n.attendance) {
      return AttendanceDetailsScreen(data: data.cast<MonthAttendanceData>());
    } else if (selectedItem == l10n.holidays) {
      return BlocProvider(
          create: (_) => getIt<HolidayReportDetailsCubit>(),
        child: HolidaysWidget(data: data.cast<MonthAttendanceData>()),
      );
    } else if (selectedItem == l10n.files) {
      return FilesWidgets(data: data.cast<MonthAttendanceData>());
    } else if (selectedItem == l10n.finance) {
      return FinanceWidget(data: data.cast<MonthAttendanceData>());
    } else if (selectedItem == l10n.overTime) {
      return OverTimeWidget(data: data.cast<MonthAttendanceData>());
    } else if (selectedItem == l10n.permissions) {
      return BlocProvider(
        create: (_) => getIt<AttendenceReportDetailsCubit>(),
        child: PermissionsWidget(data: data.cast<MonthAttendanceData>()),
      );
    } else {
      return Center(child: Text(l10n.chooseItem));
    }
  }
}
