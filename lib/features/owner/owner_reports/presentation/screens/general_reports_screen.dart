import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/buttons/icon_custom_button.dart';
import 'package:hr_wazen/shared/owner_chart/finance_container_header.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/project/secondary_appBar.dart';
import 'package:hr_wazen/shared/shared.dart';

@RoutePage()
class GeneralReportsScreen extends StatefulWidget {
  const GeneralReportsScreen({super.key});

  @override
  State<GeneralReportsScreen> createState() => _GeneralReportsScreenState();
}

class _GeneralReportsScreenState extends State<GeneralReportsScreen> {
  late final OwnerReportsCubit _cubit;
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _cubit = getIt<OwnerReportsCubit>()..loadSavedReportFilters();
  }

  @override
  void dispose() {
    _cubit.close();
    _searchController.dispose();
    super.dispose();
  }

  void _toggleSearch() {
    setState(() {
      _isSearching = !_isSearching;
      if (!_isSearching) {
        _searchController.clear();
        _searchQuery = '';
      }
    });
  }

  List<SavedReportFilterModel> _filterReports(
    BuildContext context,
    List<SavedReportFilterModel> reports,
  ) {
    if (_searchQuery.trim().isEmpty) return reports;
    final query = _searchQuery.trim().toLowerCase();
    return reports
        .where(
          (report) =>
              report.reportType.title(context).toLowerCase().contains(query),
        )
        .toList();
  }

  void _openSavedReport(SavedReportFilterModel report) {
    context.router.push(
      AnotherReportsRoute(
        title: report.reportType.title(context),
        subTitle: context.l10n.reportsSubtitle,
        enumReportsScreens: report.reportType,
        initialFromDate: DateTime.parse(report.fromDate),
        initialToDate: DateTime.parse(report.toDate),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: Scaffold(
        backgroundColor: context.primary,
        body: MainScrollBody(
          header: SecondaryAppbar(
            title: context.l10n.generalReports,
            withMore: false,

          ),
          mainView: Column(
            children: [
              InkWell(
                onTap: () {},
                child: Container(
                  margin: const EdgeInsets.only(
                    right: 20,
                    left: 20,
                    top: 20,
                  ),
                  child: SectionTitleContainerHeader(
                    title: context.l10n.generalReports,
                    subtitle: context.l10n.generalReportsSubtitle,
                    widget: IconCustomButton(
                      onTap: _toggleSearch,
                      svgIconPath: Assets.svg.icSearchIcon.path,
                    ),
                  ),
                ),
              ),
              if (_isSearching)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                  ).copyWith(top: 12),
                  child: TextField(
                    controller: _searchController,
                    autofocus: true,
                    decoration: InputDecoration(
                      hintText: context.l10n.searchNoOrLetter,
                      prefixIcon: const Icon(Icons.search),
                    ),
                    onChanged: (value) => setState(() => _searchQuery = value),
                  ),
                ),
              Expanded(
                child: BlocBuilder<OwnerReportsCubit, OwnerReportsState>(
                  buildWhen: (previous, current) => current.maybeWhen(
                    savedReportFiltersLoaded: (_) => true,
                    orElse: () => false,
                  ),
                  builder: (context, state) {
                    final savedReports = state.maybeWhen(
                      savedReportFiltersLoaded: (reports) => reports,
                      orElse: () => _cubit.savedReportFilters,
                    );

                    if (savedReports.isEmpty) {
                      return EmptyView(
                        emptyMessage: context.l10n.noFilteredReportsFound,
                      );
                    }

                    final filteredReports = _filterReports(
                      context,
                      savedReports,
                    );

                    if (filteredReports.isEmpty) {
                      return EmptyView(
                        emptyMessage: context.l10n.noFilteredReportsFound,
                      );
                    }

                    return ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: filteredReports.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 16),
                      itemBuilder: (_, index) {
                        final report = filteredReports[index];
                        return ReportsItemWidget(
                          title: report.reportType.title(context),
                          subtitle: '${report.fromDate} - ${report.toDate}',
                          onTap: () => _openSavedReport(report),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
          onRefresh: () async => _cubit.loadSavedReportFilters(),
        ),
      ),
    );
  }

  // ===========================================================================
  // DATE FILTER DIALOG
  // ===========================================================================
  void _showDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          key: UniqueKey(),
          backgroundColor: context.surface,
          title: Text(
            context.l10n.selectDate,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
          content: SingleChildScrollView(
            child: SizedBox(
              height: 380,
              width: 300,
              child: DateSelectorWidget(
                selectedDate: DateTime.now(),
                onDateSelected: (date, focusedDay) {},
                lange: context.l10n.localeName,
                events: const [],
                eventDateKey: 'startDate',
                eventsColorList: const [
                  Color(0xFFE65100),
                  Color(0xFF3D54AD),
                  Color(0xFF1B5E20),
                  Color(0xFFB71C1C),
                  Color(0xFFCCCCCC),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(context.l10n.cancel),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(context.l10n.ok),
            ),
          ],
        );
      },
    );
  }
}
