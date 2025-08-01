import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';

@RoutePage()
class RequestDetailsScreen extends StatefulWidget {
  const RequestDetailsScreen({super.key});

  @override
  State<RequestDetailsScreen> createState() => _RequestDetailsScreenState();
}

class _RequestDetailsScreenState extends State<RequestDetailsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kBackgroundColor,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildRequestTypeSection(),
            const SizedBox(height: 16),
            _buildApprovalStatusSection(),
            const SizedBox(height: 16),
            _buildDescriptionSection(),
            const SizedBox(height: 16),
            _buildRequestStatusSection(),
            const SizedBox(height: 16),
            _buildDateSection(),
            const SizedBox(height: 16),
            _buildTabSection(),
            const SizedBox(height: 16),
            SizedBox(
              height:
                  500, // Adjust height as needed or use Expanded if in a Column with other flexible widgets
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
            _buildCommentInputSection(),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.kPrimaryColor,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () {},
      ),
      title: const Text(
        'مهمة',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      centerTitle: true,
      actions: [
        IconButton(
          icon: const Icon(Icons.more_vert, color: Colors.white),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildRequestTypeSection() {
    return _buildSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.flag, color: AppColors.kRedTextColor, size: 20),
              const SizedBox(width: 8),
              const Text(
                'عنوان المهمة',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.kDarkTextColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.kLightGreenBackgroundColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'تصميم شاشة "تفاصيل الطلب" للموارد البشرية',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: AppColors.kDarkTextColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildApprovalStatusSection() {
    return _buildSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.list_alt, color: AppColors.kIconColor, size: 20),
              const SizedBox(width: 8),
              const Text(
                'وصف المهمة',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.kDarkTextColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'إنشاء تصميم شاشة تفاصيل الطلب لتطبيق الموارد البشرية بحيث تتضمن عرض نوع الطلب، حالة الموافقة، المرفقات وتاريخ الإنشاء.',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.kDarkTextColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDescriptionSection() {
    return _buildSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.info_outline,
                color: AppColors.kIconColor,
                size: 20,
              ),
              const SizedBox(width: 8),
              const Text(
                'حالة المهمة',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.kDarkTextColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildStatusDropdown('الحالة', 'قيد التنفيذ'),
              const SizedBox(width: 16),
              _buildStatusDropdown('الأولوية', 'قيد التنفيذ'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRequestStatusSection() {
    return _buildSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.schedule, color: AppColors.kIconColor, size: 20),
              const SizedBox(width: 8),
              const Text(
                'مدة المهمة',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.kDarkTextColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildDateField('يبدأ من', '1 يناير 2026'),
              const SizedBox(width: 16),
              _buildDateField('ينتهي في', '1 يناير 2026'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDateSection() {
    return _buildSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.calendar_today,
                color: AppColors.kIconColor,
                size: 20,
              ),
              const SizedBox(width: 8),
              const Text(
                'تاريخ الإنشاء',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.kDarkTextColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(
                Icons.calendar_today,
                color: AppColors.kDateIconColor,
                size: 16,
              ),
              const SizedBox(width: 8),
              const Text(
                '1 يناير 2026',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: AppColors.kDarkTextColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTabSection() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.kCardBackgroundColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.kCardShadowColor,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          TabBar(
            controller: _tabController,
            indicatorColor: AppColors.kPrimaryColor,
            labelColor: AppColors.kPrimaryColor,
            unselectedLabelColor: AppColors.kMediumTextColor,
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
          const Divider(height: 1, color: AppColors.kDividerColor),
        ],
      ),
    );
  }

  Widget _buildUpdatesSection() {
    return Column(
      children: [
        _buildCommentItem(
          'حسام محمد عبد العزيز',
          'مصمم تجربة المستخدم',
          'قام بتغيير مدة نهاية المهمة من 1 مارس 2025 إلى 1 أكتوبر 2026',
          '1 مارس 2025',
          '1 أكتوبر 2026',
        ),
        const SizedBox(height: 16),
        _buildCommentItem(
          'حسام محمد عبد العزيز',
          'مصمم تجربة المستخدم',
          'قام بتغيير أولوية المهمة من منخفضة إلى عالية',
          'منخفضة',
          'عالية',
        ),
      ],
    );
  }

  Widget _buildAttachmentsSection() {
    return Column(
      children: [
        _buildAttachmentItem(
          'بيانات معمارية التطبيق الأولى لبحث الموظفين',
          '1.4 MB',
          'XLS',
          AppColors.kDownloadIconColor,
        ),
        const SizedBox(height: 12),
        _buildAttachmentItem(
          'صورة من شاشة العمليات بطلبات الشركة',
          '34 MB',
          'JPG',
          AppColors.kDownloadIconColor,
        ),
        const SizedBox(height: 12),
        _buildAttachmentItem(
          'ملف نموذج بيانات التطبيق بحث التطبيق',
          '12 MB',
          'PDF',
          AppColors.kDeleteIconColor,
        ),
      ],
    );
  }

  Widget _buildCommentsSection() {
    return Column(
      children: [
        _buildCommentItem(
          'حسام محمد عبد العزيز',
          'مصمم تجربة المستخدم',
          'تم تحديث الملف بنجاح الآن يمكن للمستخدم رؤية كافة عمليات المستخدم بدون تعديل كبير على الواجهة الحالية حيث أن هذا يتطلب تحديث الملف بنجاح الآن يمكن للمستخدم رؤية كافة عمليات المستخدم بدون تعديل كبير على الواجهة الحالية',
          '16 يوليو 2025 | 03:40',
        ),
        const SizedBox(height: 16),
        _buildCommentItem(
          'حسام محمد عبد العزيز',
          'مصمم تجربة المستخدم',
          'شكرا لك على الملاحظة الهامة مما يزيد حجم الأعمال بشكل كبير عند تطبيق المستخدم وهذا علي أساس أولوية رقم واحد لذلك أشارك بسعة محدودة خلال الأيام القادمة والله',
          '16 يوليو 2025 | 03:40',
        ),
      ],
    );
  }

  Widget _buildCommentInputSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.kCardBackgroundColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.kCardShadowColor,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'قم بكتابة تعليق...',
                hintStyle: TextStyle(color: AppColors.kInputHintColor),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
              ),
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: AppColors.kDarkTextColor,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.kSendButtonColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'إرسال',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.kCardBackgroundColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.kCardShadowColor,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildStatusDropdown(String label, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: AppColors.kMediumTextColor,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.kBorderColor),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.kDarkTextColor,
                  ),
                ),
                const Icon(
                  Icons.keyboard_arrow_down,
                  color: AppColors.kIconColor,
                  size: 20,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateField(String label, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: AppColors.kMediumTextColor,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.kBorderColor),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.calendar_today,
                  color: AppColors.kDateIconColor,
                  size: 16,
                ),
                const SizedBox(width: 8),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.kDarkTextColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAttachmentItem(
    String title,
    String size,
    String type,
    Color iconColor,
  ) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(Icons.download, color: iconColor, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.kAttachmentTextColor,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                size,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: AppColors.kAttachmentSizeColor,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: _getFileTypeColor(type),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            type,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCommentItem(
    String name,
    String title,
    String comment,
    String date, [
    String? oldValue,
    String? newValue,
  ]) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.kCardBackgroundColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.kCardShadowColor,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: AppColors.kPrimaryColor,
                child: Text(
                  name.substring(0, 1),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.kDarkTextColor,
                      ),
                    ),
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: AppColors.kMediumTextColor,
                      ),
                    ),
                  ],
                ),
              ),
              if (oldValue == null && newValue == null) ...[
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.edit,
                        color: AppColors.kEditIconColor,
                        size: 16,
                      ),
                      onPressed: () {},
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: const Icon(
                        Icons.delete,
                        color: AppColors.kDeleteIconColor,
                        size: 16,
                      ),
                      onPressed: () {},
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),
          Text(
            comment,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.kDarkTextColor,
            ),
          ),
          if (oldValue != null && newValue != null) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                Text(
                  oldValue,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColors.kMediumTextColor,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.arrow_forward,
                  size: 12,
                  color: AppColors.kMediumTextColor,
                ),
                const SizedBox(width: 8),
                Text(
                  newValue,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColors.kDarkTextColor,
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 8),
          Text(
            date,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: AppColors.kMediumTextColor,
            ),
          ),
        ],
      ),
    );
  }

  Color _getFileTypeColor(String type) {
    switch (type.toUpperCase()) {
      case 'PDF':
        return const Color(0xFFE53E3E);
      case 'XLS':
      case 'XLSX':
        return const Color(0xFF38A169);
      case 'JPG':
      case 'JPEG':
      case 'PNG':
        return const Color(0xFF3182CE);
      default:
        return AppColors.kIconColor;
    }
  }
}
