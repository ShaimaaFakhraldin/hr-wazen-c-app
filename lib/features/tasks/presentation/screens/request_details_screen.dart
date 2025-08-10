import 'dart:math' as math;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/widgets/date_time_picker_dialog.dart';
import 'package:hr_wazen/shared/widgets/scrollable_text_view.dart';
import 'package:hr_wazen/shared/widgets/text_view_scrolling.dart';

// Enum for Task Status
enum TaskStatus { pending, inProgress, completed, cancelled }

// Enum for Task Priority
enum TaskPriority { low, medium, high, urgent }

@RoutePage()
class RequestDetailsScreen extends StatefulWidget {
  const RequestDetailsScreen({super.key});

  @override
  State<RequestDetailsScreen> createState() => _RequestDetailsScreenState();
}

class _RequestDetailsScreenState extends State<RequestDetailsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // State variables for dropdowns
  TaskStatus _currentStatus = TaskStatus.inProgress;
  TaskPriority _currentPriority = TaskPriority.medium;
  String selectedDateValue1 =
      '${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}';
  String selectedDateValue2 =
      '${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}';
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // Spacing Constants
  double cardPadding = 16;
  double horizontalPadding = 16;
  double borderRadius = 12;
  double smallBorderRadius = 8;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryTeal,
      body: Stack(
        children: [
          // AppBar
          SafeArea(
            child: Container(
              width: double.infinity,
              height: kToolbarHeight,
              padding: const EdgeInsets.all(5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.more_vert,
                      color: AppColors.whiteText,
                    ),
                    onPressed: () {},
                  ),
                  const Text(
                    'مهمة',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.arrow_forward,
                      color: AppColors.whiteText,
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
          ),
          // Main Content
          Padding(
            padding: const EdgeInsets.only(top: kToolbarHeight + 50),
            child: Column(
              children: [
                Opacity(
                  opacity: 0.30,
                  child: Container(
                    width: 48,
                    height: 6,
                    decoration: ShapeDecoration(
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30),
                      ),
                    ),
                    margin: const EdgeInsets.only(top: 20),
                    padding: const EdgeInsets.all(20),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildTaskTitleSection(),
                          const SizedBox(height: 10),

                          _buildTaskDescriptionSection(),
                          const SizedBox(height: 10),
                          const ScrollableTextViewDynamic(
                            paddingTrackHorizontal: 10,
                            text:
                                '''Setting up a screen design for leave or advance request details.
Include request type, approval status, attachments and creation date.
Include request type.
Setting up a screen design for leave or advance request details.
Include request type, approval status, attachments and creation date.
Include request type.''',
                          ),
                          const SizedBox(height: 10),

                          _buildTaskStatusSection(),
                          const SizedBox(height: 10),

                          _buildTaskDurationSection(),
                          const SizedBox(height: 10),

                          _buildTabSection(),
                          const SizedBox(height: 16),
                          SizedBox(
                            height: 400,
                            child: TabBarView(
                              controller: _tabController,
                              children: [
                                _buildUpdatesSection(),
                                _buildCommentsSection(),
                                _buildAttachmentsSection(),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskTitleSection() {
    return _buildSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8),
                child: Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.rotationY(math.pi),
                  child: Assets.svg.icHighLight.svg(width: 19, height: 19),
                ),
              ),
              const Text(
                'عنوان المهمة',
                style: TextStyle(
                  color: Color(0xFF15131F),
                  fontSize: 14,
                  fontFamily: '29LT Bukra',
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.lightGreenBackground,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Text(
              'تصميم شاشة "تفاصيل الطلب" للموارد البشرية',
              style: TextStyle(
                color: Colors.black,
                fontSize: 14,
                fontFamily: 'Bahij TheSansArabic',
                fontWeight: FontWeight.w500,
                height: 1.50,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskDescriptionSection() {
    return _buildSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8),
                child: Assets.svg.icContainer.svg(width: 19, height: 19),
              ),
              const Text(
                'وصف المهمة',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.darkText,
                ),
              ),
            ],
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.lightGreenBackground,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const TextViewScrolling(
              // trackVisibility: true,
              // trackColor: Color(0xFF009BC4),
              // scrollbarColor: Color(0xFFCCCECE),
              // scrollbarThickness: 10,
              // crossAxisMargin: 10,
              text:
                  'إعداد تصميم شاشة تفاصيل طلبات الإجازة أو السلف.\n'
                  'شمل نوع الطلب، حالة الموافقة، المرفقات وتاريخ الإنشاء.\n'
                  'تشمل نوع الطلب.\n'
                  'إعداد تصميم شاشة تفاصيل طلبات الإجازة أو السلف.\n'
                  'شمل نوع الطلب، حالة الموافقة، المرفقات وتاريخ الإنشاء.\n'
                  'تشمل نوع الطلب.',
              textStyle: TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontFamily: 'Bahij TheSansArabic',
                fontWeight: FontWeight.w500,
                height: 1.60,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskStatusSection() {
    return _buildSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8),
                child: Assets.svg.icFlagAlt.svg(width: 19, height: 19),
              ),
              const Text(
                'حالة المهمة',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.darkText,
                ),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: _buildStatusDropdown(
                  label: 'الحالة',
                  currentStatus: _currentStatus,
                  onStatusChanged: (TaskStatus? newStatus) {
                    if (newStatus != null) {
                      setState(() {
                        _currentStatus = newStatus;
                      });
                    }
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildPriorityDropdown(
                  label: 'الأولوية',
                  currentPriority: _currentPriority,
                  onPriorityChanged: (TaskPriority? newPriority) {
                    if (newPriority != null) {
                      setState(() {
                        _currentPriority = newPriority;
                      });
                    }
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTaskDurationSection() {
    return _buildSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8),
                child: Assets.svg.icAlert.svg(width: 19, height: 19),
              ),
              const Text(
                'مدة المهمة',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.darkText,
                ),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(child: _buildStartDateField('يبدأ من')),
              const SizedBox(width: 16),
              Expanded(child: _buildEndDateField('ينتهي في')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTabSection() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadowColor,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          TabBar(
            controller: _tabController,
            indicatorColor: AppColors.primaryTeal,
            labelColor: AppColors.primaryTeal,
            unselectedLabelColor: AppColors.grayLabel,
            labelStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
            unselectedLabelStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
            tabs: const [
              Tab(text: 'التحديثات'),
              Tab(text: 'التعليقات'),
              Tab(text: 'المرفقات'),
            ],
          ),
          Container(height: 1, color: AppColors.sectionDivider),
        ],
      ),
    );
  }

  Widget _buildUpdatesSection() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildUpdateItem(
            'حسام محمد عبد العزيز',
            'قام بتغيير مدة نهاية المهمة',
            'ينتهي في',
            '1 مارس 2025',
            '1 أكتوبر 2026',
          ),
          const SizedBox(height: 16),
          _buildUpdateItem(
            'حسام محمد عبد العزيز',
            'قام بتغيير أولوية المهمة',
            'الأولوية',
            'منخفضة',
            'عالية',
          ),
        ],
      ),
    );
  }

  Widget _buildCommentsSection() {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: Center(
        child: Text(
          'لا توجد تعليقات',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: AppColors.darkText,
          ),
        ),
      ),
    );
  }

  Widget _buildAttachmentsSection() {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: Center(
        child: Text(
          'لا توجد مرفقات',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: AppColors.darkText,
          ),
        ),
      ),
    );
  }

  Widget _buildSectionCard({required Widget child}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadowColor,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }

  // Custom Status Dropdown
  Widget _buildStatusDropdown({
    required String label,
    required TaskStatus currentStatus,
    required void Function(TaskStatus?) onStatusChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: AppColors.grayLabel,
              ),
            ),
            const SizedBox(width: 4),
            const Icon(
              Icons.info_outline,
              color: AppColors.grayLabel,
              size: 16,
            ),
          ],
        ),
        const SizedBox(height: 4),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: _getStatusColor(currentStatus),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: _getStatusColor(currentStatus).withOpacity(0.2),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<TaskStatus>(
              value: currentStatus,
              isDense: true,
              icon: const Icon(
                Icons.keyboard_arrow_down,
                color: Colors.white,
                size: 16,
              ),
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
              dropdownColor: Colors.white,
              borderRadius: BorderRadius.circular(7.60),
              items: TaskStatus.values.map((TaskStatus status) {
                return DropdownMenuItem<TaskStatus>(
                  value: status,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _getStatusColor(status),
                      borderRadius: BorderRadius.circular(7.60),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _getStatusText(status),
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
              onChanged: onStatusChanged,
              selectedItemBuilder: (BuildContext context) {
                return TaskStatus.values.map<Widget>((TaskStatus status) {
                  return Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _getStatusText(status),
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  );
                }).toList();
              },
            ),
          ),
        ),
      ],
    );
  }

  // Custom Priority Dropdown
  Widget _buildPriorityDropdown({
    required String label,
    required TaskPriority currentPriority,
    required void Function(TaskPriority?) onPriorityChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: AppColors.grayLabel,
              ),
            ),
            const SizedBox(width: 4),
            const Icon(
              Icons.info_outline,
              color: AppColors.grayLabel,
              size: 16,
            ),
          ],
        ),
        const SizedBox(height: 4),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: _getPriorityColor(currentPriority),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: _getPriorityColor(currentPriority).withOpacity(0.2),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<TaskPriority>(
              value: currentPriority,
              isDense: true,
              icon: const Icon(
                Icons.keyboard_arrow_down,
                color: Colors.white,
                size: 16,
              ),
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
              dropdownColor: Colors.white,
              borderRadius: BorderRadius.circular(7.60),
              items: TaskPriority.values.map((TaskPriority priority) {
                return DropdownMenuItem<TaskPriority>(
                  value: priority,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _getPriorityColor(priority),
                      borderRadius: BorderRadius.circular(7.60),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _getPriorityText(priority),
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
              onChanged: onPriorityChanged,
              selectedItemBuilder: (BuildContext context) {
                return TaskPriority.values.map<Widget>((TaskPriority priority) {
                  return Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _getPriorityText(priority),
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  );
                }).toList();
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStartDateField(String label) {
    return InkWell(
      onTap: () {
        showDialog<void>(
          context: context,
          builder: (dialogContext) => DateTimePickerDialog(
            onDateTimeSelected: (awesomeDateTime) {
              setState(() {
                selectedDateValue1 =
                    '${awesomeDateTime.date.year}-${awesomeDateTime.date.month}-${awesomeDateTime.date.day}'; // Update the state variable
              });
            },
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: AppColors.grayLabel,
                ),
              ),
              const SizedBox(width: 4),
              const Icon(
                Icons.info_outline,
                color: AppColors.grayLabel,
                size: 16,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.lightGreenBackground,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.calendar_today,
                  color: AppColors.grayLabel,
                  size: 16,
                ),
                const SizedBox(width: 8),

                Text(
                  selectedDateValue1,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.darkText,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEndDateField(String label) {
    return InkWell(
      onTap: () {
        showDialog<void>(
          context: context,
          builder: (dialogContext) => DateTimePickerDialog(
            onDateTimeSelected: (awesomeDateTime) {
              setState(() {
                selectedDateValue2 =
                    '${awesomeDateTime.date.year}-${awesomeDateTime.date.month}-${awesomeDateTime.date.day}'; // Update the state variable
              });
            },
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: AppColors.grayLabel,
                ),
              ),
              const SizedBox(width: 4),
              const Icon(
                Icons.info_outline,
                color: AppColors.grayLabel,
                size: 16,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.lightGreenBackground,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.calendar_today,
                  color: AppColors.grayLabel,
                  size: 16,
                ),
                const SizedBox(width: 8),

                Text(
                  selectedDateValue2,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.darkText,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUpdateItem(
    String userName,
    String action,
    String fieldName,
    String oldValue,
    String newValue,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.lightGreenBackground,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            userName,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.darkText,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            action,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.darkText,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.info_outline,
                            color: AppColors.grayLabel,
                            size: 14,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '$fieldName في',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.grayLabel,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        oldValue,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: AppColors.darkText,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Icon(
                  Icons.arrow_back,
                  color: AppColors.grayLabel,
                  size: 16,
                ),
              ),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.info_outline,
                            color: AppColors.grayLabel,
                            size: 14,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '$fieldName في',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.grayLabel,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        newValue,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: AppColors.darkText,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Helper methods for status colors and text
  Color _getStatusColor(TaskStatus status) {
    switch (status) {
      case TaskStatus.pending:
        return const Color(0xFFFFA726); // Orange
      case TaskStatus.inProgress:
        return const Color(0xFF42A5F5); // Blue
      case TaskStatus.completed:
        return const Color(0xFF66BB6A); // Green
      case TaskStatus.cancelled:
        return const Color(0xFFEF5350); // Red
    }
  }

  String _getStatusText(TaskStatus status) {
    switch (status) {
      case TaskStatus.pending:
        return 'معلق';
      case TaskStatus.inProgress:
        return 'قيد التنفيذ';
      case TaskStatus.completed:
        return 'مكتمل';
      case TaskStatus.cancelled:
        return 'ملغي';
    }
  }

  // Helper methods for priority colors and text
  Color _getPriorityColor(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.low:
        return const Color(0xFF66BB6A); // Green
      case TaskPriority.medium:
        return const Color(0xFF42A5F5); // Blue
      case TaskPriority.high:
        return const Color(0xFFFFA726); // Orange
      case TaskPriority.urgent:
        return const Color(0xFFEF5350); // Red
    }
  }

  String _getPriorityText(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.low:
        return 'منخفضة';
      case TaskPriority.medium:
        return 'متوسطة';
      case TaskPriority.high:
        return 'عالية';
      case TaskPriority.urgent:
        return 'عاجلة';
    }
  }
}
