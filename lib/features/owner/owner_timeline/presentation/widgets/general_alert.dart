import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/widgets/filter_date_field.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/get_general_alert_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/cubits/owner_timeline_cubit.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/cubits/owner_timeline_state.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/MultiSelectionDropDown.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/alert_department_widget.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/descrption_widget.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/builder/task_section_header_widget.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/info/task_title_section_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:hr_wazen/shared/buttons/primary_button.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/project/secondary_appBar.dart';

@RoutePage()
class GeneralAlertScreen extends StatefulWidget {
  const GeneralAlertScreen({super.key});

  @override
  State<GeneralAlertScreen> createState() => _GeneralAlertScreenState();
}

class _GeneralAlertScreenState extends State<GeneralAlertScreen> {
  final _discController = TextEditingController();
  final _titleController = TextEditingController();

  String? selectedValue;
  int? selectedEventId;
  bool _isEventInitialized = false;

  DateTime? startDate;
  DateTime? endDate;

  List<GetGeneralAlertModelDataEmployees?> _selectedItems = [];
  final dateFormat = DateFormat('dd-MM-yyyy');

  Future<void> _pickDate({required bool isStart}) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isStart
          ? startDate ?? DateTime.now()
          : endDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          startDate = picked;
        } else {
          endDate = picked;
        }
      });
    }
  }

  @override
  void initState() {
    context.read<OwnerTimelineCubit>().getGeneralAlertData(showLoader: true);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<OwnerTimelineCubit, OwnerTimelineState>(
      listener: (context, state) {
        if (state.error != null) {
          context.errorToast(message: state.error!);

        }
        if (state.success != null) {
          context.successToast(message: state.success!);

          // clear inputs
          _titleController.clear();
          _discController.clear();
          _selectedItems.clear();
          selectedValue = null;
          selectedEventId = null;
          _isEventInitialized = false;

          setState(() {});
          context.router.pop(true);
        }
      },
      child: Scaffold(
        backgroundColor: context.primary,
        body: MainScrollBody(
          isScrollable: true,
          header: SecondaryAppbar(
            title: context.l10n.generalAlert,
            withMore: false,
          ),
          mainView: _buildMainContent(context),
          onRefresh: () async {},
        ),
        bottomNavigationBar: BlocBuilder<OwnerTimelineCubit, OwnerTimelineState>(
          builder: (context, state) {
            return Container(
              color: context.surface,
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 5),
              child: SafeArea(
                top: false,
                child: PrimaryButton(
                  onPressed: state.isSendingAlert
                      ? null
                      : () {
                    final selectedEmployeeIds =
                    _selectedItems.map((e) => e!.id).toList();
                    if (selectedEventId == null ) {
                      context.errorToast(message:context.l10n.pleaseSelectAlertType);

                      return;
                    }     if (_titleController.text.isEmpty ) {
                      context.errorToast(message: context.l10n.pleaseAddAlertTitle);

                      return;
                    }
                    if (_discController.text == ' '|| _discController.text.isEmpty) {
                      context.errorToast(message:context.l10n.pleaseAddDescription);
                      return;
                    }

                    if ( _selectedItems.isEmpty) {

                      context.errorToast(message:context.l10n.pleaseSelectEmployees);
                      return;
                    }


                     print('selectedItem:${_selectedItems}');
                    context.read<OwnerTimelineCubit>().sendGeneralAlert(
                      eventNameAr: _titleController.text,
                      eventNameEn: _titleController.text,
                      description: _discController.text,
                      eventType: selectedEventId!,
                      employees: selectedEmployeeIds,
                      startDate: startDate != null
                          ? dateFormat.format(startDate!)
                          : null,
                      endDate: endDate != null
                          ? dateFormat.format(endDate!)
                          : null,
                      status: 1
                    );
                  },
                  text: state.isSendingAlert ? context.l10n.sending : context.l10n.send,
                  color: context.primary,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildMainContent(BuildContext context) {
    return BlocBuilder<OwnerTimelineCubit, OwnerTimelineState>(
      builder: (context, state) {
        final isLoading = state.isLoading;
        final generalData = state.generalAlertModel;
        final events = generalData?.eventType ?? [];

        final List<String> options = events
            .where((e) => e?.name != null)
            .map((e) => e!.name!)
            .toList();

        if (!_isEventInitialized && events.isNotEmpty) {
          selectedValue = events.first!.name;
          selectedEventId = events.first!.id;
          _isEventInitialized = true;
        }

        return Skeletonizer(
          enabled: isLoading,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// نوع التنبيه
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: CustomDepartmentWidget(
                    icon: Assets.svg.notebook.path,
                    title: context.l10n.alertType,
                    width: double.infinity,
                    selectedValue: selectedValue ?? context.l10n.selectAlertType,
                    options: options,
                    onChanged: (value) {
                      final selectedEvent =
                      events.firstWhere((e) => e?.name == value);

                      setState(() {
                        selectedValue = selectedEvent!.name;
                        selectedEventId = selectedEvent.id;
                      });
                    },
                  ),
                ),

                const SizedBox(height: 20),

                /// عنوان التنبيه
                TaskTitleSectionWidget(
                  title:context.l10n.alertTitle,
                  controller: _titleController,
                  onEditingComplete: isLoading ? null : () {},
                ),

                const SizedBox(height: 20),

                /// الوصف
                DescrptionWidget(
                  title: context.l10n.shortDescription,
                  textController: _discController,
                ),

                const SizedBox(height: 20),

                /// مدة الإنجاز
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: TaskSectionHeader(
                    title:context.l10n.executionDuration,
                    iconPath: Assets.svg.icClock.path,
                    isLoading: isLoading,
                  ),
                ),

                const SizedBox(height: 10),

                /// التاريخ
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(child: Text('${context.l10n.startsAt}ⓘ',style: TextStyle(
                            color: Color(0xff666666)
                          ),)),
                          const SizedBox(width: 10),
                          Expanded(child: Text('${context.l10n.endsAt}ⓘ',style: TextStyle(
                              color: Color(0xff666666)
                          )))
                        ],
                      ),
                      const SizedBox(height: 5),
                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () => _pickDate(isStart: true),
                              child: FilterDateField(
                                date: startDate != null
                                    ? dateFormat.format(startDate!)
                                    : context.l10n.selectDate,
                                label: context.l10n.selectDate,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: GestureDetector(
                              onTap: () => _pickDate(isStart: false),
                              child: FilterDateField(
                                date: endDate != null
                                    ? dateFormat.format(endDate!)
                                    : context.l10n.selectDate,
                                label: context.l10n.selectDate,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                /// الموظفين
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: MultiSelectDropdown(
                    title: context.l10n.employees,
                    employees: generalData?.employees ?? [],
                    onSelectionChanged: (selected) {
                      _selectedItems = selected;
                      print('emplye:${_selectedItems}');
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
