part of 'reports_scene.dart';

class ReportsSceneContent extends StatelessWidget {
  const ReportsSceneContent({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: context.surface,
      appBar: const CustomAppBar(),
      body: MainScrollBody(
        onRefresh: () async {},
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
                            context.read<ReportsCubit>().selectedItem == title,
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
          child: BlocBuilder<ReportsCubit, ReportsState>(
            builder: (context, state) {
              return state.when(
                initial: () => Center(child: Text(l10n.chooseItem)),
                attendanceLoaded: (data) =>
                    _buildBottomContent(context, data, false),
                holidaysLoaded: (data) =>
                    _buildBottomContent(context, data, false),
                filesLoaded: (data) =>
                    _buildBottomContent(context, data, false),
                financeLoaded: (data) =>
                    _buildBottomContent(context, data, false),
                overTimeLoaded: (data) =>
                    _buildBottomContent(context, data, false),
                permissionsLoaded: (data) =>
                    _buildBottomContent(context, data, false),
                loading: () =>
                    //const Center(child: CircularProgressIndicator()),
                    _buildBottomContent(context, const [], true),
                error: (String message) => Center(child: Text(message)),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildBottomContent(
    BuildContext context,
    List<ReportsDataDataEntity>? data,
    bool loading,
  ) {
    final l10n = context.l10n;
    final selectedItem = context.read<ReportsCubit>().selectedItem;
    if (loading) {
      return LoadingReportWidget(
        loading: true,
        data: const [],
        type: selectedItem ?? '',
      );
    }

    if (selectedItem == null) {
      return Center(child: Text(l10n.chooseItem));
    }

    if (data == null || data.isEmpty) {
      return Center(
        child: Text(
          l10n.detailsFound,
          style: context.labelMedium?.copyWith(
            fontSize: AppDimens.f2XL,
            fontWeight: FontWeight.w600,
            color: context.labelMedium?.color?.withValues(alpha: 0.3),
            height: 1.4,
          ),
        ),
      );
    } else {
      if (selectedItem == l10n.attendance) {
        return AttendanceDetailsScreen(data: data);
      } else if (selectedItem == l10n.holidays) {
        return HolidaysWidget(data: data);
      } else if (selectedItem == l10n.files) {
        return FilesWidgets(data: data);
      } else if (selectedItem == l10n.finance) {
        return FinanceWidget(data: data);
      } else if (selectedItem == l10n.overTime) {
        return OverTimeWidget(data: data);
      } else if (selectedItem == l10n.permissions) {
        return PermissionsWidget(data: data);
        ;
      } else {
        return Center(child: Text(l10n.chooseItem));
      }
    }
  }
}
