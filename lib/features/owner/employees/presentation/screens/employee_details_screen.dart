import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/services/whatsapp_tel_service.dart';
import 'package:hr_wazen/features/owner/employees/data/models/employee_info_model.dart';
import 'package:hr_wazen/features/owner/employees/data/models/owner_employees_entity.dart';
import 'package:hr_wazen/features/owner/employees/employees.dart';
import 'package:hr_wazen/features/owner/employees/presentation/cubits/employee_cubit.dart';
import 'package:hr_wazen/features/owner/employees/presentation/widget/employee_info_widget.dart';
import 'package:hr_wazen/features/owner/employees/presentation/widget/general_info_widget.dart';
import 'package:hr_wazen/features/owner/employees/presentation/widget/performance_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/project/secondary_appBar.dart';
import 'package:hr_wazen/shared/widgets/custom_app_bar.dart';
import 'package:skeletonizer/skeletonizer.dart';

@RoutePage()
class EmployeeDetailsScreen extends StatefulWidget {
  const EmployeeDetailsScreen({super.key, required this.employeeId});

  final int employeeId;

  //final OwnerEmployeesEntityDataEmployees ownerEmployees;

  @override
  State<EmployeeDetailsScreen> createState() => _EmployeeDetailsScreenState();
}

class _EmployeeDetailsScreenState extends State<EmployeeDetailsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();

    context.read<EmployeeCubit>()
        .getEmployeeInfo(widget.employeeId,
      showLoader: true
    );
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.surface,
      body: MainScrollBody(
        header: SecondaryAppbar(
          title: context.l10n.employeeDetail,
          withMore: false,
        ),
        onRefresh: () async {},
        mainView: _buildMainContent(),
      ),
    );
  }

  Widget _buildMainContent() {
    return BlocBuilder<EmployeeCubit, EmployeeState>(
      builder: (context, state) {
        final employees =state.employeeInfoData;
       final employee =employees?.employee;
       final attendence =employees?.attendance;
       final tasks= employees?.tasks;

        return Skeletonizer(
          enabled: state.isLoadingEmployees,
          child: DefaultTabController(
            length: 3,
            child: NestedScrollView(
              headerSliverBuilder: (context, innerBoxIsScrolled) {
                return [
                  SliverToBoxAdapter(
                    child: _buildProfileHeader(employee),
                  ),
                  SliverOverlapAbsorber(
                    handle: NestedScrollView.sliverOverlapAbsorberHandleFor(
                        context),
                    sliver: SliverAppBar(
                      pinned: true,
                      backgroundColor: context.surface,
                      toolbarHeight: 0,
                      bottom: TabBar(
                        labelColor: context.primary,
                        unselectedLabelColor: Colors.grey,
                        indicator: UnderlineTabIndicator(
                          borderSide: BorderSide(
                            width: 2.0,
                            color: context
                                .primary, // This will definitely change the color
                          ),
                          insets: const EdgeInsets.symmetric(horizontal: 10.0),
                        ),
                        dividerColor: Colors.grey.shade300,
                        indicatorAnimation: TabIndicatorAnimation.elastic,
                        dividerHeight: 0.5,
                        indicatorSize: TabBarIndicatorSize.tab,
                        labelStyle: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                        tabs: [
                          Tab(text: context.l10n.generalInfo),
                          Tab(text: context.l10n.employmentInfo),
                          Tab(text: context.l10n.jobPerformance),
                        ],
                      ),
                    ),
                  ),
                ];
              },
              // 2. The scrollable content goes here
              body: TabBarView(
                children: [
                  _wrapInScroll(buildGeneralInfoTab(context,employee)),
                  _wrapInScroll(buildEmployeeInfoTab(context,employee)),
                  _wrapInScroll(const buildPerformanceTab()),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _wrapInScroll(Widget child) {
    return Builder(
      builder: (context) {
        return CustomScrollView(
          slivers: [
            SliverOverlapInjector(
              handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
            ),
            SliverToBoxAdapter(child: child),
          ],
        );
      },
    );
  }

  Widget _buildProfileHeader(EmployeeInfoModelDataEmployee? employee) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, top: 20),
      child: Column(
        children: [
          Container(
            width: 120,
            height: 110,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(20), // Rounded corners
              border: Border.all(color: Colors.white, width: 3),
              // boxShadow: [
              //   BoxShadow(
              //     color: Colors.black.withOpacity(0.1),
              //     blurRadius: 10,
              //     offset: const Offset(0, 4),
              //   ),
              // ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(
                17,
              ), // Slightly less than container
              child: Image.asset(
                Assets.images.editAvatar.path,
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(height: 12),

          // 2. Name and Job Title
          Text(
          context.isArabic?  employee?.employeeNameAr ??' ' : employee?.employeeNameEn??"",
            style: const TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            context.isArabic?  employee?.jobNameAr ??' ' : employee?.jobNameAr??"",
            style: const TextStyle(color: Colors.black, fontSize: 14),
          ),

          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildCircularAction(Assets.svg.call.path,onTap: () => launchCall(employee?.phone ?? ""),),
              const SizedBox(width: 20),
              _buildCircularAction(Assets.svg.message.path,onTap: () => launchWhatsApp(employee?.phone ?? "")),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCircularAction(String img,{VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Skeleton.replace(
        replacement: const Bone.square(size: 40,uniRadius: 10,),
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: context.primary,
            borderRadius: BorderRadius.circular(12),
          ),
          child: SvgPicture.asset(img),
        ),
      ),
    );
  }
}
