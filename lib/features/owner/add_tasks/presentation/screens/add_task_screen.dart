import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_constants.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/utilities/helper.dart';
import 'package:hr_wazen/features/owner/add_tasks/presentation/widget/employee_list_widget.dart';
import 'package:hr_wazen/features/owner/add_tasks/presentation/widget/projects_custom_dropDown.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/widgets/filter_date_field.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/get_task_data_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/cubits/owner_timeline_cubit.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/cubits/owner_timeline_state.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/MultiSelectionDropDown.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/alert_department_widget.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/descrption_widget.dart';
import 'package:hr_wazen/features/tasks/domain/enums/task_priority_enum.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/builder/section_builder_card_widget.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/builder/task_section_header_widget.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/duration/task_duration_section_widget.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/info/task_title_section_widget.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/status/task_status_section_widget.dart';
import 'package:hr_wazen/shared/buttons/primary_button.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/project/secondary_appBar.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:intl/intl.dart';
import 'package:hr_wazen/shared/widgets/GenericDropdownWidget.dart';
import 'package:skeletonizer/skeletonizer.dart';

@RoutePage()
class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  TextEditingController titleController = TextEditingController();
  TextEditingController _discController = TextEditingController();
  String? selectedValue;
  String? selectedPriorityValue;
  int? selectedId;
  int? selectedStageId;
  String? selectedPriority;
  List<GetTaskDataModelDataProjectsStages?> currentStages = [];
  String? selectedStageValue; // لحفظ المرحلة المختارة
  DateTime? startDate;
  DateTime? endDate;
  bool _isEventInitialized = false;
  bool _isPriorityEventInitialized =false;
  List<GetTaskDataModelDataUsers?> _selectedItems = [];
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
    context.read<OwnerTimelineCubit>().getTaskData(showLoader: true);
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
          titleController.clear();
          _discController.clear();
          _selectedItems.clear();
          selectedValue = null;
          selectedId = null;
          selectedPriorityValue=null;
          selectedPriority=null;
          selectedStageValue=null;
          selectedStageId=null;
          _isEventInitialized = false;
          _isPriorityEventInitialized=false;

          setState(() {});
          context.router.pop(true);
        }
      },
  child: Scaffold(
      backgroundColor: context.primary,
      body: MainScrollBody(
        header: SecondaryAppbar(
          title:context.l10n.addTask,
          withMore: false,
        ),
        mainView: _buildMainContent(context),
        onRefresh: () async {},
      ),
      bottomNavigationBar: BlocBuilder<OwnerTimelineCubit, OwnerTimelineState>(
        builder: (context, state) {
          return Container(
            color: context.surface,
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
            child: SafeArea(
              top: false,
              child:  PrimaryButton(
                onPressed: state.isSendingAlert
                    ? null
                    : () {
                  final selectedEmployeeIds =
                  _selectedItems.map((e) => e!.id).toList();
                  if (selectedId == null ) {
                    context.errorToast(message:context.l10n.selectProject);

                    return;
                  }     if (titleController.text.isEmpty ) {
                    context.errorToast(message: context.l10n.enterTaskTitle);

                    return;
                  }

                  if ( _selectedItems.isEmpty) {

                    context.errorToast(message:context.l10n.selectUsers);
                    return;
                  }
                  if ( selectedStageId==null) {

                    context.errorToast(message:context.l10n.chooseAStatus);
                    return;
                  }


                  print('selectedItem:${_selectedItems}');
                  context.read<OwnerTimelineCubit>().addTask(
                      projectId: int.parse(selectedId.toString()),
                      title: titleController.text,
                      description: _discController.text,

                      assignees: selectedEmployeeIds,

                      dueDate: endDate != null
                          ? dateFormat.format(endDate!).toFormattedDate(
                        AppConstants.dateFormatPattern ,
                      )
                          : null,
                  priority: selectedPriority,
                    stageId: selectedStageId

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
        final taskData = state.taskDataModel;
        final projectList = taskData?.projects ?? [];
        final priotitiesList = taskData?.priorities ?? [];
        final usersList = taskData?.users ?? [];

        // final List<String> projectOptions = projectList
        //     .where((e) => e?.name != null)
        //     .map((e) => e!.name!)
        //     .toList();
        final List<int> projectOptions = projectList
            .where((e) => e?.id != null)
            .map((e) => e!.id!)
            .toList();

        if (selectedId != null) {
          final selectedProject = projectList.firstWhere(
                (e) => e?.id == selectedId,
            orElse: () => null,
          );
          currentStages = selectedProject?.stages ?? [];
          print('current Stages:$currentStages');
        }

        final List<String> stageOptions = currentStages
            .map((e) => e?.name as String)
            .toList();

        final List<String> priorities = priotitiesList
            .where((e) => e?.label != null)
            .map((e) => e!.label!)
            .toList();

        if (!_isEventInitialized && projectList.isNotEmpty) {
          selectedValue = projectList.first!.name;
          selectedId = projectList.first!.id;
          _isEventInitialized = true;
        }
        if (!_isPriorityEventInitialized && priotitiesList.isNotEmpty) {
          selectedPriorityValue = priotitiesList.first!.label;
          _isPriorityEventInitialized = true;
        }
        return Skeletonizer(
         enabled: isLoading,
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 80),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 35),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: CustomProjectListDropDown(
                    icon:Assets.svg.icHighLight.path,
                    title: context.l10n.projectName,
                    width: double.infinity,
                    selectedValue: selectedId ?? 0,
                    options: projectOptions,
                    projects: projectList,
                    onChanged: (value) {
                      final selectedProject = projectList.firstWhere((e) => e?.id == value);
                      setState(() {
                        selectedId = selectedProject?.id;
                        print('ProjectId:$selectedId');
                        selectedStageValue = null;
                        currentStages = selectedProject?.stages ?? [];
                      });
                    },
                  ),
                ),
                const SizedBox(height: 20),
                TaskTitleSectionWidget(
                  title: context.l10n.taskTitle,
                  controller: titleController,
                  onEditingComplete: () {},
                ),
                const SizedBox(height: 20),
                DescrptionWidget(
                  title: context.l10n.taskDesc,
                  textController: _discController,
                  hint: context.l10n.enterTaskDesc,
                  max: 5,
                ),
                const SizedBox(height: 20),
                SectionBuilderCardWidget(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TaskSectionHeader(
                        title: context.l10n.taskStatus,
                        iconPath: Assets.svg.icFlagAlt.path,
                        withDirectionalSvg: false,
                        isLoading: isLoading,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: GenericDropdownWidget<String>(
                              hint:context.l10n.chooseStage ,
                              currentValue: selectedStageValue,
                              label: context.l10n.statue,
                              items: stageOptions,
                              onChanged: (value) {
                                final selectedStage = currentStages.firstWhere((e) => e?.name == value);
                                setState(() {
                                  selectedStageValue = value;
                                selectedStageId=selectedStage!.id;
                                });
                              },
                              itemBuilder: (value) => Text(value),
                              selectedItemBuilder: (value) => Text(value),
                              textColorOnBackground: ThemeColors.primary,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: GenericDropdownWidget<String>(
                              label: context.l10n.priority,
                              hint: context.l10n.choosePriority,
                              currentValue: selectedPriorityValue,
                              textColorOnBackground: ThemeColors.primary,
                              items: priorities,
                              onChanged: (value) {
                                final selected =
                                priotitiesList.firstWhere((e) => e?.label == value);
                                setState(() {
                                  selectedPriorityValue = selected?.label;
                                  selectedPriority=selected?.id;
                                });
                              },
                              itemBuilder: (value) => Text(value),
                              selectedItemBuilder: (value) => Text(value),

                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: TaskSectionHeader(
                    title: context.l10n.taskDuration,
                    iconPath: Assets.svg.icClock.path,
                    isLoading: false,
                  ),
                ),
                   const SizedBox(height: 10,),

                /// التاريخ
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(child: Text('${context.l10n.startsAt}ⓘ',
                            style: TextStyle(
                                color: Color(0xff666666)
                            ),)),
                          const SizedBox(width: 10),
                          Expanded(child: Text('${context.l10n.endsAt}ⓘ',
                              style: TextStyle(
                                  color: Color(0xff666666)
                              )))
                        ],
                      ),
                      const SizedBox(height: 5),
                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () => {},
                              child: FilterDateField(
                                date: dateFormat.format(DateTime.now())
                                ,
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
                  child: UsersMultiSelectDropdown(
                    title: context.l10n.users,
                    employees: usersList,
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
