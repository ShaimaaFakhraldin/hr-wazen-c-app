import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';



// ─── Models ──────────────────────────────────────────────────────────

class Assignee {
  final int id;
  final String name;
  const Assignee({required this.id, required this.name});
}

class Task {
  final int id;
  final String name;
  final String? description;
  final String? startDate;
  final String? endDate;
  final String? priority;
  final List<Assignee> assignees;
  const Task({
    required this.id,
    required this.name,
    this.description,
    this.startDate,
    this.endDate,
    this.priority,
    this.assignees = const [],
  });
}

class Stage {
  final int id;
  final String name;
  final Color color;
  final String category;
  final List<Task> tasks;
  const Stage({
    required this.id,
    required this.name,
    required this.color,
    required this.category,
    required this.tasks,
  });
}

// ─── Data ─────────────────────────────────────────────────────────────

final List<Stage> boardData = [
  Stage(
    id: 1,
    name: 'للتنفيذ',
    color: const Color(0xFF909399),
    category: 'not_started',
    tasks: [
      Task(
        id: 27,
        name: 'تصميم شاشة "تفاصيل الطلب" الموارد البشرية',
        description:
        'إعداد تصميم UI لشاشة تعرض تفاصيل طلبات الإجازة أو السلف، تشمل: نوع الطلب، حالة الموافقة، المرفقات، وتاريخ الإنشاء.',
        startDate: '2026-02-24',
        endDate: '2026-02-24',
        priority: 'critical',
        assignees: [
          Assignee(id: 3443, name: 'post5'),
          Assignee(id: 3523, name: 'eng.ahmad'),
          Assignee(id: 666749, name: 'محمد ابراهيم العلم'),
          Assignee(id: 666929, name: 'عادل محمد'),
        ],
      ),
      Task(
        id: 1,
        name: 'update title',
        startDate: '2025-09-16',
        priority: 'low',
        assignees: [Assignee(id: 3583, name: '11223344455')],
      ),
    ],
  ),
  Stage(
    id: 2,
    name: 'قيد التنفيذ',
    color: const Color(0xFF409EFF),
    category: 'active',
    tasks: [],
  ),
  Stage(
    id: 3,
    name: 'تم التنفيذ',
    color: const Color(0xFF67C23A),
    category: 'closed',
    tasks: [
      Task(
        id: 30,
        name: 'مهمه 1',
        description: 'وصف المهمه وصف المهمه وصف المهمه وصف المهمه وصف المهمه',
        startDate: '2026-03-01',
        endDate: '2026-03-02',
        priority: 'critical',
        assignees: [
          Assignee(id: 3443, name: 'post5'),
          Assignee(id: 3523, name: 'eng.ahmad'),
        ],
      ),
      Task(
        id: 26,
        name: 'test2',
        description: 'aaaaaaaaaa',
        startDate: '2026-02-24',
        endDate: '2026-02-24',
        priority: 'critical',
        assignees: [
          Assignee(id: 3443, name: 'post5'),
          Assignee(id: 3523, name: 'eng.ahmad'),
          Assignee(id: 666749, name: 'محمد ابراهيم العلم'),
          Assignee(id: 666929, name: 'عادل محمد'),
          Assignee(id: 3585, name: 'نواف الجعيد'),
        ],
      ),
      Task(
        id: 3,
        name: 'تصميم شاشة "تفاصيل الطلب" الموارد البشرية',
        description: 'إعداد تصميم UI لشاشة تعرض تفاصيل طلبات الإجازة أو السلف',
        startDate: '2025-08-16',
        priority: 'low',
        assignees: [Assignee(id: 3583, name: '11223344455')],
      ),
    ],
  ),
];

// ─── Helpers ──────────────────────────────────────────────────────────

const _avatarColors = [
  Color(0xFF6C5CE7), Color(0xFF00B894), Color(0xFF0984E3),
  Color(0xFFE17055), Color(0xFFFDCB6E), Color(0xFFFD79A8),
  Color(0xFF00CEC9), Color(0xFFA29BFE), Color(0xFF55EFC4),
  Color(0xFFFAB1A0),
];

Color avatarColor(int id) => _avatarColors[id % _avatarColors.length];

String getInitials(String name) {
  final parts = name.trim().split(RegExp(r'[\s@.]'));
  return parts.where((p) => p.isNotEmpty).take(2).map((p) => p[0].toUpperCase()).join('');
}

const Map<String, Map<String, dynamic>> priorityConfig = {
  'critical': {'label': 'حرج',    'color': Color(0xFFFF4757), 'bg': Color(0x1FFF4757)},
  'high':     {'label': 'عالي',   'color': Color(0xFFFF6B35), 'bg': Color(0x1FFF6B35)},
  'medium':   {'label': 'متوسط',  'color': Color(0xFFFFA502), 'bg': Color(0x1FFFA502)},
  'low':      {'label': 'منخفض', 'color': Color(0xFF2ED573), 'bg': Color(0x1F2ED573)},
};

// ─── Screen ───────────────────────────────────────────────────────────
@RoutePage()
class TasksBoardScreen extends StatelessWidget {
  const TasksBoardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final totalTasks  = boardData.fold(0, (s, st) => s + st.tasks.length);
    final doneTasks   = boardData.firstWhere((s) => s.category == 'closed').tasks.length;
    final activeTasks = boardData.firstWhere((s) => s.category == 'active').tasks.length;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        const Text('لوحة المهام',
                            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Color(0xFFEEF0F8))),
                        const SizedBox(height: 4),
                        Text('إدارة ومتابعة المهام حسب الحالة',
                            style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.35))),
                      ]),
                    ),
                    Row(children: [
                      _StatChip(label: 'إجمالي', value: totalTasks,  color: const Color(0xFFA29BFE)),
                      const SizedBox(width: 8),
                      _StatChip(label: 'نشطة',   value: activeTasks, color: const Color(0xFF409EFF)),
                      const SizedBox(width: 8),
                      _StatChip(label: 'منجزة',  value: doneTasks,   color: const Color(0xFF67C23A)),
                    ]),
                  ],
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: boardData.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 14),
                    itemBuilder: (ctx, i) => StageColumn(stage: boardData[i]),
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Stat Chip ────────────────────────────────────────────────────────────────

class _StatChip extends StatelessWidget {
  final String label;
  final int value;
  final Color color;
  const _StatChip({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(12),
        // ✅ Border.all = uniform color → safe with borderRadius
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Text('$value', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: color)),
        const SizedBox(height: 2),
        Text(label, style: TextStyle(fontSize: 10, color: Colors.white.withOpacity(0.35))),
      ]),
    );
  }
}

// ─── Stage Column ─────────────────────────────────────────────────────────────

class StageColumn extends StatelessWidget {
  final Stage stage;
  const StageColumn({super.key, required this.stage});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 290,
      child: Column(children: [
        // ── Column Header ──
        // FIX: Cannot use borderRadius with non-uniform border colors.
        // Solution: Use ClipRRect for rounding + Border.all for the outer border,
        // then add a separate bottom accent container inside.
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.04),
              // ✅ Border.all = uniform color → safe with borderRadius via ClipRRect
              border: Border.all(color: Colors.white.withOpacity(0.07)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
                  child: Row(children: [
                    Container(
                      width: 10, height: 10,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: stage.color,
                        boxShadow: [BoxShadow(color: stage.color.withOpacity(0.6), blurRadius: 6)],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(stage.name,
                          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFFE0E3F0))),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 2),
                      decoration: BoxDecoration(color: stage.color.withOpacity(0.15), borderRadius: BorderRadius.circular(20)),
                      child: Text('${stage.tasks.length}',
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: stage.color)),
                    ),
                  ]),
                ),
                // ✅ Bottom accent as a separate Container — no border conflict
                Container(height: 2, color: stage.color),
              ],
            ),
          ),
        ),

        // ── Tasks Area ──
        Expanded(
          child: ClipRRect(
            borderRadius: const BorderRadius.vertical(bottom: Radius.circular(14)),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.015),
                // ✅ Border.all = uniform color → safe
                border: Border.all(color: Colors.white.withOpacity(0.07)),
              ),
              child: stage.tasks.isEmpty
                  ? Center(
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  const Text('📭', style: TextStyle(fontSize: 28)),
                  const SizedBox(height: 8),
                  Text('لا توجد مهام', style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.2))),
                ]),
              )
                  : ListView.separated(
                padding: const EdgeInsets.all(10),
                itemCount: stage.tasks.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (ctx, i) => TaskCard(task: stage.tasks[i], stageColor: stage.color),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}

// ─── Task Card ────────────────────────────────────────────────────────────────

class TaskCard extends StatefulWidget {
  final Task task;
  final Color stageColor;
  const TaskCard({super.key, required this.task, required this.stageColor});
  @override
  State<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard> {
  bool _expanded = false;

  bool get _isOverdue {
    if (widget.task.endDate == null) return false;
    try { return DateTime.parse(widget.task.endDate!).isBefore(DateTime.now()); }
    catch (_) { return false; }
  }

  @override
  Widget build(BuildContext context) {
    final priority = widget.task.priority != null ? priorityConfig[widget.task.priority] : null;
    final shown = widget.task.assignees.take(3).toList();
    final extra = widget.task.assignees.length - 3;

    return GestureDetector(
      onTap: () => setState(() => _expanded = !_expanded),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.04),
          borderRadius: BorderRadius.circular(14),
          // ✅ Border.all = uniform color → safe with borderRadius
          border: Border.all(color: Colors.white.withOpacity(0.08)),
        ),
        child: Stack(children: [
          // Right accent strip (using Positioned — not part of BoxDecoration border)
          Positioned(
            right: -14, top: -14, bottom: -14,
            child: Container(
              width: 3,
              decoration: BoxDecoration(
                color: widget.stageColor.withOpacity(0.7),
                borderRadius: const BorderRadius.horizontal(right: Radius.circular(14)),
              ),
            ),
          ),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // Title + priority
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(
                child: Text(
                  widget.task.name.isEmpty ? 'بدون عنوان' : widget.task.name,
                  style: TextStyle(
                    fontSize: 13, fontWeight: FontWeight.w600, height: 1.5,
                    color: widget.task.name.isEmpty ? Colors.white.withOpacity(0.3) : const Color(0xFFEEF0F8),
                  ),
                  textDirection: TextDirection.rtl,
                ),
              ),
              if (priority != null) ...[
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(color: priority['bg'] as Color, borderRadius: BorderRadius.circular(20)),
                  child: Text(priority['label'] as String,
                      style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: priority['color'] as Color)),
                ),
              ],
            ]),
            // Expandable description
            AnimatedCrossFade(
              duration: const Duration(milliseconds: 200),
              crossFadeState: _expanded && widget.task.description != null
                  ? CrossFadeState.showSecond : CrossFadeState.showFirst,
              firstChild: const SizedBox.shrink(),
              secondChild: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(widget.task.description ?? '',
                    style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.45), height: 1.6),
                    textDirection: TextDirection.rtl),
              ),
            ),
            const SizedBox(height: 10),
            // Footer: dates + avatars
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Wrap(spacing: 5, runSpacing: 4, children: [
                if (widget.task.startDate != null)
                  _DateChip(date: widget.task.startDate!, isOverdue: false),
                if (widget.task.endDate != null)
                  _DateChip(date: '→ ${widget.task.endDate!}', isOverdue: _isOverdue),
              ]),
              if (widget.task.assignees.isNotEmpty)
                SizedBox(
                  width: (shown.length + (extra > 0 ? 1 : 0)) * 18.0 + 6,
                  height: 24,
                  child: Stack(clipBehavior: Clip.none, children: [
                    ...shown.asMap().entries.map((e) => Positioned(
                      right: e.key * 18.0,
                      child: _AvatarWidget(user: e.value, size: 24),
                    )),
                    if (extra > 0)
                      Positioned(
                        right: shown.length * 18.0,
                        child: Container(
                          width: 24, height: 24,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.1),
                            border: Border.all(color: const Color(0xFF1A1D2E), width: 2),
                          ),
                          child: Center(child: Text('+$extra', style: const TextStyle(fontSize: 8, color: Colors.white54))),
                        ),
                      ),
                  ]),
                ),
            ]),
          ]),
        ]),
      ),
    );
  }
}

// ─── Date Chip ────────────────────────────────────────────────────────────────

class _DateChip extends StatelessWidget {
  final String date;
  final bool isOverdue;
  const _DateChip({required this.date, required this.isOverdue});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: isOverdue ? const Color(0x1FFF4757) : Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(date,
          style: TextStyle(fontSize: 10,
              color: isOverdue ? const Color(0xFFFF4757) : Colors.white.withOpacity(0.4))),
    );
  }
}

// ─── Avatar Widget ────────────────────────────────────────────────────────────

class _AvatarWidget extends StatelessWidget {
  final Assignee user;
  final double size;
  const _AvatarWidget({required this.user, required this.size});
  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: user.name,
      child: Container(
        width: size, height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: avatarColor(user.id),
          border: Border.all(color: const Color(0xFF1A1D2E), width: 2),
        ),
        child: Center(
          child: Text(getInitials(user.name),
              style: TextStyle(fontSize: size * 0.36, fontWeight: FontWeight.w700, color: Colors.white)),
        ),
      ),
    );
  }
}