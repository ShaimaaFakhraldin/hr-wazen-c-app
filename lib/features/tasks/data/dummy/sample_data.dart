import 'package:flutter/material.dart';
import 'package:hr_wazen/features/tasks/domain/enums/task_status_enum.dart';
import 'package:hr_wazen/shared/avatar/avatar_model.dart';

import '../models/task_model.dart';

/// Sample data provider for tasks
class SampleData {
  /// Sample users with network images and fallback colors
  static List<AvatarModel> getSampleUsers() {
    return [
      const AvatarModel(
        id: '1',
        name: 'أحمد محمد',
        imageUrl: 'https://randomuser.me/api/portraits/men/1.jpg',
        backgroundColor: Color(0xFF4ECDC4),
      ),
      const AvatarModel(
        id: '2',
        name: 'فاطمة علي',
        imageUrl: 'https://randomuser.me/api/portraits/women/2.jpg',
        backgroundColor: Color(0xFFD4A574),
      ),
      const AvatarModel(
        id: '3',
        name: 'محمد حسن',
        imageUrl: null, // This will show fallback icon
        backgroundColor: Color(0xFF8E8E93),
      ),
      const AvatarModel(
        id: '4',
        name: 'سارة أحمد',
        imageUrl: 'https://randomuser.me/api/portraits/women/4.jpg',
        backgroundColor: Color(0xFF5AC8FA),
      ),
      const AvatarModel(
        id: '5',
        name: 'عبدالله خالد',
        imageUrl: 'https://randomuser.me/api/portraits/men/5.jpg',
        backgroundColor: Color(0xFF34C759),
      ),
    ];
  }

  /// Get sample tasks for demonstration
  static List<TaskModel> getSampleTasks() {
    final today = DateTime.now();
    final tomorrow = today.add(const Duration(days: 1));
    final yesterday = today.subtract(const Duration(days: 1));
    final dayAfterTomorrow = today.add(const Duration(days: 2));
    final threeDaysAgo = today.subtract(const Duration(days: 3));
    final nextWeek = today.add(const Duration(days: 7));

    final users = getSampleUsers();

    return [
      // Today's tasks
      TaskModel(
        id: '1',
        title: 'تصميم شاشة "تفاصيل الطلب" الموارد البشرية',
        description:
            'إعداد تصميم لا شاشة تعرض تفاصيل طلبات الإجازة أو السلف، تشمل:\nنوع الطلب، حالة الموافقة، المرفقات، وتاريخ الإنشاء.',
        status: TaskStatusEnum.inProgress,
        startTime: DateTime(today.year, today.month, today.day, 9, 0),
        endTime: DateTime(today.year, today.month, today.day, 10, 30),
        date: today,
        hasAttachment: false,
        assignedUsers: [
          users[0],
          users[1],
          users[2],
          users[3],
        ], // 4 users - now visible
      ),
      TaskModel(
        id: '2',
        title: 'مراجعة الكود البرمجي',
        description: 'مراجعة طلبات السحب للميزة الجديدة المطبقة في النظام.',
        status: TaskStatusEnum.inProgress,
        startTime: DateTime(today.year, today.month, today.day, 11, 0),
        endTime: DateTime(today.year, today.month, today.day, 12, 0),
        date: today,
        hasAttachment: true,
        canAdd: true,
        assignedUsers: [
          users[0],
          users[1],
          users[2],
          users[3],
          users[4],
        ], // 5 users - now visible
      ),
      TaskModel(
        id: '3',
        title: 'عرض تقديمي للعميل',
        description:
            'تقديم النماذج الأولية النهائية للتصميم للعميل للموافقة عليها.',
        status: TaskStatusEnum.pending,
        startTime: DateTime(today.year, today.month, today.day, 14, 0),
        endTime: DateTime(today.year, today.month, today.day, 15, 30),
        date: today,
        hasAttachment: true,
        assignedUsers: [
          users[1],
          users[2],
          users[3],
          users[4],
        ], // 4 users - already visible
      ),

      // Tomorrow's tasks
      TaskModel(
        id: '4',
        title: 'تخطيط السبرينت',
        description: 'تخطيط المهام وتقدير الجهد للسبرينت القادم.',
        status: TaskStatusEnum.pending,
        startTime: DateTime(tomorrow.year, tomorrow.month, tomorrow.day, 10, 0),
        endTime: DateTime(tomorrow.year, tomorrow.month, tomorrow.day, 11, 30),
        date: tomorrow,
        hasAttachment: false,
        assignedUsers: [
          users[0],
          users[1],
          users[2],
          users[3],
        ], // 4 users - now visible
      ),
      TaskModel(
        id: '5',
        title: 'ترحيل قاعدة البيانات',
        description: 'تنفيذ ترحيل مخطط قاعدة البيانات للميزات الجديدة.',
        status: TaskStatusEnum.pending,
        startTime: DateTime(tomorrow.year, tomorrow.month, tomorrow.day, 13, 0),
        endTime: DateTime(tomorrow.year, tomorrow.month, tomorrow.day, 14, 0),
        date: tomorrow,
        hasAttachment: true,
        assignedUsers: [
          users[2],
          users[4],
          users[0],
          users[1],
        ], // 4 users - now visible
      ),

      // Yesterday's tasks
      TaskModel(
        id: '6',
        title: 'إصلاح الأخطاء',
        description: 'إصلاح الأخطاء الحرجة التي أبلغ عنها فريق ضمان الجودة.',
        status: TaskStatusEnum.completed,
        startTime: DateTime(
          yesterday.year,
          yesterday.month,
          yesterday.day,
          9,
          30,
        ),
        endTime: DateTime(
          yesterday.year,
          yesterday.month,
          yesterday.day,
          11,
          0,
        ),
        date: yesterday,
        hasAttachment: false,
        assignedUsers: [
          users[1],
          users[3],
          users[0],
          users[2],
        ], // 4 users - now visible
      ),
      TaskModel(
        id: '7',
        title: 'اختبار المستخدم',
        description:
            'إجراء جلسات اختبار المستخدم لمكونات واجهة المستخدم الجديدة.',
        status: TaskStatusEnum.cancelled,
        startTime: DateTime(
          yesterday.year,
          yesterday.month,
          yesterday.day,
          15,
          0,
        ),
        endTime: DateTime(
          yesterday.year,
          yesterday.month,
          yesterday.day,
          16,
          30,
        ),
        date: yesterday,
        hasAttachment: true,
        assignedUsers: [
          users[0],
          users[2],
          users[4],
          users[1],
        ], // 4 users - now visible
      ),

      // Day after tomorrow
      TaskModel(
        id: '8',
        title: 'مراجعة التصميم',
        description:
            'مراجعة والموافقة على مفاهيم التصميم الجديدة لتطبيق الهاتف المحمول.',
        status: TaskStatusEnum.pending,
        startTime: DateTime(
          dayAfterTomorrow.year,
          dayAfterTomorrow.month,
          dayAfterTomorrow.day,
          10,
          0,
        ),
        endTime: DateTime(
          dayAfterTomorrow.year,
          dayAfterTomorrow.month,
          dayAfterTomorrow.day,
          11,
          0,
        ),
        date: dayAfterTomorrow,
        hasAttachment: false,
        assignedUsers: [
          users[1],
          users[0],
          users[2],
          users[3],
        ], // 4 users - now visible
      ),

      // Three days ago
      TaskModel(
        id: '9',
        title: 'توثيق واجهة برمجة التطبيقات',
        description: 'إكمال توثيق واجهة برمجة التطبيقات للنقاط الجديدة.',
        status: TaskStatusEnum.completed,
        startTime: DateTime(
          threeDaysAgo.year,
          threeDaysAgo.month,
          threeDaysAgo.day,
          14,
          0,
        ),
        endTime: DateTime(
          threeDaysAgo.year,
          threeDaysAgo.month,
          threeDaysAgo.day,
          16,
          0,
        ),
        date: threeDaysAgo,
        hasAttachment: true,
        assignedUsers: [
          users[3],
          users[4],
          users[0],
          users[1],
        ], // 4 users - now visible
      ),
      TaskModel(
        id: '10',
        title: 'تدقيق الأمان',
        description: 'إجراء تدقيق أمني على نظام المصادقة.',
        status: TaskStatusEnum.completed,
        startTime: DateTime(
          threeDaysAgo.year,
          threeDaysAgo.month,
          threeDaysAgo.day,
          9,
          0,
        ),
        endTime: DateTime(
          threeDaysAgo.year,
          threeDaysAgo.month,
          threeDaysAgo.day,
          12,
          0,
        ),
        date: threeDaysAgo,
        hasAttachment: false,
        assignedUsers: [
          users[0],
          users[1],
          users[2],
          users[3],
        ], // 4 users - now visible
      ),

      // Next week
      TaskModel(
        id: '11',
        title: 'إطلاق المنتج',
        description: 'إطلاق إصدار المنتج الجديد إلى الإنتاج.',
        status: TaskStatusEnum.pending,
        startTime: DateTime(nextWeek.year, nextWeek.month, nextWeek.day, 9, 0),
        endTime: DateTime(nextWeek.year, nextWeek.month, nextWeek.day, 17, 0),
        date: nextWeek,
        hasAttachment: true,
        assignedUsers: users, // All users (5 users) - already visible
      ),
      TaskModel(
        id: '12',
        title: 'استعراض الفريق',
        description: 'إجراء اجتماع استعراض السبرينت مع الفريق.',
        status: TaskStatusEnum.pending,
        startTime: DateTime(nextWeek.year, nextWeek.month, nextWeek.day, 15, 0),
        endTime: DateTime(nextWeek.year, nextWeek.month, nextWeek.day, 16, 0),
        date: nextWeek,
        hasAttachment: false,
        assignedUsers: [
          users[2],
          users[3],
          users[0],
          users[1],
        ], // 4 users - now visible
      ),
    ];
  }

  /// Get tasks for a specific date
  static List<TaskModel> getTasksForDate(DateTime date) {
    final allTasks = getSampleTasks();
    return allTasks.where((task) {
      return task.date.year == date.year &&
          task.date.month == date.month &&
          task.date.day == date.day;
    }).toList();
  }

  /// Get dates that have tasks (for event indicators)
  static Set<DateTime> getDatesWithTasks() {
    final allTasks = getSampleTasks();
    return allTasks
        .map((task) => DateTime(task.date.year, task.date.month, task.date.day))
        .toSet();
  }

  /// Get task count for a specific date
  static int getTaskCountForDate(DateTime date) {
    return getTasksForDate(date).length;
  }

  /// Check if a date has any tasks
  static bool hasTasksOnDate(DateTime date) {
    return getTasksForDate(date).isNotEmpty;
  }
}
