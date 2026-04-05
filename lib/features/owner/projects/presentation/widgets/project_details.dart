import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/utilities/helper.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/active_closed_projects_model.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/info/task_description_section_widget.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/info/task_title_section_widget.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/list/empty_tasks_view.dart';
import 'package:hr_wazen/shared/avatar/avatar_section_widget.dart';
import 'package:hr_wazen/shared/project/directional_svg.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';
import 'package:hr_wazen/shared/project/secondary_appBar.dart';
import 'package:hr_wazen/gen/assets.gen.dart';


@RoutePage()
class ProjectDetailsScreen extends StatefulWidget {
  const ProjectDetailsScreen({required this.project, super.key});
 final ActiveClosedProjectsModelDataList? project;

  @override
  State<ProjectDetailsScreen> createState() => _ProjectDetailsScreenState();
}

class _ProjectDetailsScreenState extends State<ProjectDetailsScreen>
    with SingleTickerProviderStateMixin{
  TextEditingController titleController = TextEditingController();
  TextEditingController taskController = TextEditingController();
  TextEditingController complateTaskaskController = TextEditingController();
  TextEditingController statusController = TextEditingController();
  late final TabController _tabController;
  int selectedTabIndex = 0;

  String? desc;
  @override
  void initState() {
    super.initState();
    titleController.text = widget.project?.name ?? '';
    taskController.text = widget.project?.totalTasks.toString()??'';
    complateTaskaskController.text = widget.project?.completedTasks.toString()??'';
    statusController.text = widget.project?.status??'';
    desc =widget.project?.description.toString();
    _tabController = TabController(
        length: widget.project?.stages?.length ?? 0,
        vsync: this
    );

    // إضافة مستمع للتغيرات لتحديث الواجهة عند سحب الـ Tab أو الضغط عليه
    _tabController.addListener(() {
      // indexIsChanging تكون true أثناء حركة الأنميشن
      // نحن نريد التحديث فقط عندما تنتهي الحركة ويستقر الـ index
      if (!_tabController.indexIsChanging) {
        if (selectedTabIndex != _tabController.index) { // تأكدي أن الـ index اختلف فعلاً
          setState(() {
            selectedTabIndex = _tabController.index;
          });
        }
      }
    });

  }
  @override
  void dispose() {
    _tabController.dispose(); // ضروري لتجنب تسريب الذاكرة
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final stages = widget.project?.stages ?? [];
    return Scaffold(
      body: MainScrollBody(
        header: SecondaryAppbar(
          title: context.l10n.details,
          withMore: false,
        ),
        mainView: _buildMainContent(context,stages),
        onRefresh: () async {},
      ),
    );
  }
  Widget _buildMainContent(BuildContext context,
      List<ActiveClosedProjectsModelDataListStages> stages) {

    return SingleChildScrollView(
      key: const PageStorageKey('project_details_scroll'),
      padding: const EdgeInsets.only(bottom: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 35),
          TaskTitleSectionWidget(
            title: context.l10n.projectName,
            controller: titleController,
            onEditingComplete: () {},
            isEnable: false,
          ),
          const SizedBox(height: 20),
          InkWell(
            child: TaskDescriptionSectionWidget(
                title: context.l10n.projectDescription,
                textDescriptions: desc ?? ''
            ),
          ),

          const SizedBox(height: 20),
          TaskTitleSectionWidget(
            title: context.l10n.totalTasks,
            controller: taskController,
            iconPath: Assets.svg.totalTask.path,
            onEditingComplete: () {},
            isEnable: false,
          ),
          const SizedBox(height: 20),
          TaskTitleSectionWidget(
            title: context.l10n.completedTasks,
            controller: complateTaskaskController,
            iconPath: Assets.svg.complatedTask.path,
            onEditingComplete: () {},
            isEnable: false,
          ),
          const SizedBox(height: 20),
          TaskTitleSectionWidget(
            title: context.l10n.projectStatus,
            iconPath: Assets.svg.icFlagAlt.path,
            controller: statusController,
            onEditingComplete: () {},
            isEnable: false,
          ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SvgPicture.asset(Assets.svg.notebook.path, width: 20),
                  const SizedBox(width: 8),
                  Text(
                    context.l10n.tasks,
                    style: context.labelMedium?.copyWith(fontSize: 14,
                        fontWeight: FontWeight.w700),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // --- الجزء الديناميكي للـ Tabs ---
              if (stages.isNotEmpty) ...[
                Column(
                  children: [
                    TabBar(
                      controller: _tabController,
                      isScrollable: true,
                      // استخدام index الـ controller أضمن في الـ animation
                      labelColor:
                      colorFromHex(stages[_tabController.index].color
                          ?? '#000000'),
                      labelStyle:TextStyle(fontSize: 18),
                      unselectedLabelColor: Colors.grey,
                      indicatorColor:
                      colorFromHex(stages[_tabController.index].color
                          ?? '#000000'),
                      indicator: UnderlineTabIndicator(
                        borderSide: BorderSide(
                          width: 3.0, // خليته 3 عشان يبان اللون بوضوح
                          color:colorFromHex(stages[_tabController.index].color
                              ?? '#000000'),
                        ),
                        insets: const EdgeInsets.symmetric(horizontal: 16.0),
                      ),
                      indicatorSize: TabBarIndicatorSize.label, // بيخلي الخط على قد الكلمة بالظبط (أشيك)
                      tabs: stages.map((stage) =>
                          Tab(text: stage.name ?? 'Unknown')).toList(),
                    ),

                    const SizedBox(height: 15),

                    // عرض المهام بناءً على التبويب المختار
                    _buildTasksList(stages[_tabController.index].tasks),                ],
                ),
              ] else
                const Center(child: Text("No Stages Available")),            ],

          ),
        ),

        const SizedBox(height: 20),

        ],
      ),
    );
  }

  // ودجت منفصلة لعرض قائمة المهام
  Widget _buildTasksList(List<ActiveClosedProjectsModelDataListStagesTasks?>? tasks) {
    if (tasks == null || tasks.isEmpty) {
      return MainCardWidget(
        child: SizedBox(
          height: 100,
          child: Center(
            child: Text(
              context.l10n.noTasksRecently,
              textAlign: TextAlign.right,
              style: context.labelLarge?.copyWith(
                color: AppColors.textGrayColor,
              ),
            ),
          ),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true, // ضروري جداً لأننا داخل SingleChildScrollView
      physics: const NeverScrollableScrollPhysics(), // لمنع التعارض في السكرول
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        if (task == null) return const SizedBox.shrink();
        return _TaskItemCard(
          key: ValueKey(task.id),
          task: task,
          loading: false,
        );
      },
    );
  }}
class _TaskItemCard extends StatelessWidget {
  const _TaskItemCard({
    required this.task, required this.loading, super.key,
  });

  final ActiveClosedProjectsModelDataListStagesTasks task;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return  InkWell(
      onTap:(){
        //show filter bottomsheet
        //  _showBottomSheetMenu(context,projectCubit);

      },
      child: Container(
        margin: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: context.adaptiveBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xff9B9B9B).withValues(alpha: 0.15),
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppDimens.x3s),
          onTap: () {
            // context.router.push(
            //   TaskDetailsWidgetRoute(task: task),
            // );
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // --- Start Date ---
              Padding(
                padding:
                const EdgeInsets.symmetric(vertical: 4, horizontal: 5),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      Assets.svg.icAlert.path,
                      width: AppDimens.f2XL,
                      height: AppDimens.f2XL,
                      colorFilter: ColorFilter.mode(
                        loading
                            ? context.shimmerColor
                            : const Color(0xFFFF6969),
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(width: 2),
                    Text(
                      task.startDate ??'',
                      style: context.labelMedium!.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                        fontFamily: 'Rubik-Medium',
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppDimens.x5s),

              // --- Task Title ---
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 4, horizontal: 5),
                    child: DirectionalSvg(
                      assetName: Assets.svg.icHighLight.path,
                      size: 19,
                      colorFilter: loading
                          ? ColorFilter.mode(
                          context.shimmerColor, BlendMode.srcIn)
                          : null,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      task.name ??'',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.labelMedium?.copyWith(fontSize: 14),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: AppDimens.x5s),

              // --- Description ---
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 5),
                child: Text(
                  task.description ??'',
                  // : context.l10n.noDateFound,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  style: context.labelMedium?.copyWith(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    height: 1.60,
                  ),
                ),
              ),

              const SizedBox(height: AppDimens.x5s),

              // --- Assigned Users ---
              // ✅ مفيش Flexible جوا Padding - ده كان سبب الـ crash
              const Padding(
                padding: EdgeInsets.symmetric(
                    vertical: 5, horizontal: 5),
                child: Row(

                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}