import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/employees/data/models/owner_employees_entity.dart';
import 'package:hr_wazen/features/owner/employees/presentation/widget/employee_info_widget.dart';
import 'package:hr_wazen/features/owner/employees/presentation/widget/general_info_widget.dart';
import 'package:hr_wazen/features/owner/employees/presentation/widget/performance_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/project/secondary_appBar.dart';
import 'package:hr_wazen/shared/widgets/custom_app_bar.dart';

@RoutePage()
class EmployeeDetailsScreen extends StatefulWidget {
  const EmployeeDetailsScreen({required this.ownerEmployees, super.key});
  final OwnerEmployeesEntityDataEmployees ownerEmployees;

  @override
  State<EmployeeDetailsScreen> createState() => _EmployeeDetailsScreenState();
}

class _EmployeeDetailsScreenState extends State<EmployeeDetailsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.surface,
      body: MainScrollBody(
        header: SecondaryAppbar(
          title:context.l10n.employeeDetail,
          withMore: false,
        ),
        onRefresh: () async {},
        mainView: _buildMainContent(),
      ),
    );
  }

  Widget _buildMainContent() {
    return DefaultTabController(
      length: 3,
      child: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverToBoxAdapter(
              child: _buildProfileHeader(),
            ),
            SliverOverlapAbsorber(
              handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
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
                  tabs:  [
                    Tab(text:context.l10n.generalInfo),
                    Tab(text: context.l10n.employmentInfo),
                    Tab(text:context.l10n.jobPerformance),
                  ],
                ),
              ),
            ),
          ];
        },
        // 2. The scrollable content goes here
        body: TabBarView(
          children: [
            _wrapInScroll(buildGeneralInfoTab(context)),
            _wrapInScroll(buildEmployeeInfoTab(context)),
            _wrapInScroll(const buildPerformanceTab()),
          ],
        ),
      ),
    );
  }

  // Helper to make each tab scrollable independently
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

  Widget _buildProfileHeader() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 30, top: 20),
      child: Column(
        children: [
          // 1. Rectangular Profile Image with white border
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
            widget.ownerEmployees.employeeName ?? "",
            style: const TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            widget.ownerEmployees.job?.nameEn ?? "",
            style: const TextStyle(color: Colors.black, fontSize: 14),
          ),

          const SizedBox(height: 15),

          // 3. Action Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildCircularAction(Assets.svg.call.path),
              const SizedBox(width: 20),
              _buildCircularAction(Assets.svg.message.path),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCircularAction(String img) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: context.primary,
        borderRadius: BorderRadius.circular(12),
        // border: Border.all(color: Colors.white.withOpacity(0.4)),
      ),
      child: SvgPicture.asset(img),
    );
  }
}
