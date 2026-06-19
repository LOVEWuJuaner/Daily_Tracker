import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/day_entry.dart';
import '../services/storage_service.dart';
import '../theme/app_themes.dart';
import '../widgets/neumorphic_3d.dart';
import '../widgets/task_table.dart';

class DiaryScreen extends StatefulWidget {
  final String date;
  final AppThemeData theme;

  const DiaryScreen({
    super.key,
    required this.date,
    required this.theme,
  });

  @override
  State<DiaryScreen> createState() => _DiaryScreenState();
}

class _DiaryScreenState extends State<DiaryScreen> {
  final _storage = StorageService();
  DayEntry? _entry;
  bool _loading = true;

  final _wakeController = TextEditingController();
  final _sleepController = TextEditingController();
  final _reflectionController = TextEditingController();
  final _planController = TextEditingController();
  final _otherNotesController = TextEditingController();

  AppThemeData get t => widget.theme;

  @override
  void initState() {
    super.initState();
    _loadEntry();
  }

  Future<void> _loadEntry() async {
    final entry =
        await _storage.getDay(widget.date) ?? DayEntry(date: widget.date);
    setState(() {
      _entry = entry;
      _wakeController.text = entry.wakeUpTime;
      _sleepController.text = entry.sleepTime;
      _reflectionController.text = entry.reflection;
      _planController.text = entry.plan;
      _otherNotesController.text = entry.otherNotes;
      _loading = false;
    });
  }

  Future<void> _pickTime(
      TextEditingController controller, Function(String) onPicked) async {
    final parts = controller.text.split(':');
    final initial = TimeOfDay(
      hour: parts.length == 2 ? int.tryParse(parts[0]) ?? 7 : 7,
      minute: parts.length == 2 ? int.tryParse(parts[1]) ?? 0 : 0,
    );
    final picked = await showTimePicker(
      context: context,
      initialTime: initial,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
          child: Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.fromSeed(
                seedColor: t.primary,
                surface: t.cardBackground,
              ),
            ),
          child: child!,
        ),
      ),
    );
    if (picked != null) {
      final formatted =
          '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
      controller.text = formatted;
      if (mounted) setState(() {});
      onPicked(formatted);
      _save();
    }
  }

  Future<void> _save() async {
    if (_entry == null) return;
    _entry!.wakeUpTime = _wakeController.text;
    _entry!.sleepTime = _sleepController.text;
    _entry!.reflection = _reflectionController.text;
    _entry!.plan = _planController.text;
    _entry!.otherNotes = _otherNotesController.text;
    await _storage.saveDay(_entry!);
  }

  String _formatTitle(String date) {
    final d = DateTime.parse(date);
    const weeks = ['一', '二', '三', '四', '五', '六', '日'];
    return '${DateFormat('M月d日').format(d)}  星期${weeks[d.weekday - 1]}';
  }

  @override
  void dispose() {
    _wakeController.dispose();
    _sleepController.dispose();
    _reflectionController.dispose();
    _planController.dispose();
    _otherNotesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading || _entry == null) {
      return Scaffold(
        backgroundColor: t.background,
        body: Center(
          child: CircularProgressIndicator(color: t.primary),
        ),
      );
    }
    return Scaffold(
      backgroundColor: t.background,
      appBar: AppBar(
        backgroundColor: t.background,
        elevation: 0,
        leading: Neo3DIconButton(
          icon: Icons.arrow_back_ios_new,
          iconSize: 16,
          size: 38,
          gradientColors: [t.primaryLight, t.primary],
          shadowColor: t.shadowColor,
          iconColor: Colors.white,
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          _formatTitle(widget.date),
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: t.textPrimary,
          ),
        ),
        centerTitle: false,
        titleSpacing: 8,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTimeRow(),
            const SizedBox(height: 20),
            Divider(height: 1, color: t.divider),
            const SizedBox(height: 16),
            TaskTable(
              title: '上午',
              rows: _entry!.tasks['morning']!,
              theme: t,
              onChanged: (rows) {
                _entry!.tasks['morning'] = rows;
                _save();
              },
            ),
            TaskTable(
              title: '下午',
              rows: _entry!.tasks['afternoon']!,
              theme: t,
              onChanged: (rows) {
                _entry!.tasks['afternoon'] = rows;
                _save();
              },
            ),
            TaskTable(
              title: '晚上',
              rows: _entry!.tasks['evening']!,
              theme: t,
              onChanged: (rows) {
                _entry!.tasks['evening'] = rows;
                _save();
              },
            ),
            TaskTable(
              title: '其他时间开销',
              rows: _entry!.tasks['other']!,
              theme: t,
              onChanged: (rows) {
                _entry!.tasks['other'] = rows;
                _save();
              },
            ),
            const SizedBox(height: 24),
            _buildNotesSection(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeRow() {
    return Row(
      children: [
        Expanded(
          child: _TimeField(
            label: '起床',
            icon: Icons.wb_sunny_outlined,
            controller: _wakeController,
            theme: t,
            onTap: () =>
                _pickTime(_wakeController, (v) => _entry!.wakeUpTime = v),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _TimeField(
            label: '睡觉',
            icon: Icons.nights_stay_outlined,
            controller: _sleepController,
            theme: t,
            onTap: () =>
                _pickTime(_sleepController, (v) => _entry!.sleepTime = v),
          ),
        ),
      ],
    );
  }

  Widget _buildNotesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '随笔',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: t.textSecondary,
          ),
        ),
        const SizedBox(height: 10),
        _NoteField(
          title: '反思',
          icon: Icons.lightbulb_outline,
          controller: _reflectionController,
          theme: t,
          onChanged: () => _save(),
        ),
        const SizedBox(height: 12),
        _NoteField(
          title: '计划',
          icon: Icons.flag_outlined,
          controller: _planController,
          theme: t,
          onChanged: () => _save(),
        ),
        const SizedBox(height: 12),
        _NoteField(
          title: '其他',
          icon: Icons.edit_note,
          controller: _otherNotesController,
          theme: t,
          onChanged: () => _save(),
        ),
      ],
    );
  }
}

/// ──────────── 3D 立体时间选择字段 ────────────
class _TimeField extends StatelessWidget {
  final String label;
  final IconData icon;
  final TextEditingController controller;
  final AppThemeData theme;
  final VoidCallback onTap;

  const _TimeField({
    required this.label,
    required this.icon,
    required this.controller,
    required this.theme,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            // 3D 小图标
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [theme.primaryLight, theme.primary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(6),
                boxShadow: [
                  BoxShadow(
                    color: theme.shadowColor,
                    offset: const Offset(0, 2),
                    blurRadius: 3,
                  ),
                ],
              ),
              child: Icon(icon, size: 13, color: Colors.white),
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(fontSize: 11, color: theme.textSecondary),
            ),
          ],
        ),
        const SizedBox(height: 6),
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              color: theme.inputBackground,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: theme.inputBorder, width: 1),
              boxShadow: [
                BoxShadow(
                  color: theme.shadowColor,
                  offset: const Offset(0, 3),
                  blurRadius: 6,
                ),
                BoxShadow(
                  color: Colors.white.withValues(alpha: 0.5),
                  offset: const Offset(0, -0.5),
                  blurRadius: 0,
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.access_time,
                    size: 14, color: Colors.grey),
                const SizedBox(width: 6),
                Text(
                  controller.text.isEmpty ? '--:--' : controller.text,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: controller.text.isEmpty
                        ? theme.textHint
                        : theme.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// ──────────── 3D 立体笔记输入框（自动扩展高度） ────────────
class _NoteField extends StatelessWidget {
  final String title;
  final IconData icon;
  final TextEditingController controller;
  final AppThemeData theme;
  final VoidCallback onChanged;

  const _NoteField({
    required this.title,
    required this.icon,
    required this.controller,
    required this.theme,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [theme.accent1, theme.primary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(6),
                boxShadow: [
                  BoxShadow(
                    color: theme.shadowColor,
                    offset: const Offset(0, 2),
                    blurRadius: 3,
                  ),
                ],
              ),
              child: Icon(icon, size: 13, color: Colors.white),
            ),
            const SizedBox(width: 6),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: theme.textSecondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Container(
          width: double.infinity,
          padding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: theme.inputBackground,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: theme.inputBorder, width: 0.5),
            boxShadow: [
              BoxShadow(
                color: theme.shadowColor,
                offset: const Offset(0, 3),
                blurRadius: 6,
              ),
              BoxShadow(
                color: Colors.white.withValues(alpha: 0.5),
                offset: const Offset(0, -0.5),
                blurRadius: 0,
              ),
            ],
          ),
          child: TextField(
            controller: controller,
            onChanged: (_) => onChanged(),
            maxLines: null,
            minLines: 2,
            keyboardType: TextInputType.multiline,
            textInputAction: TextInputAction.newline,
            style: TextStyle(fontSize: 13, color: theme.textPrimary),
            decoration: InputDecoration(
              hintText: '写点什么...',
              hintStyle: TextStyle(fontSize: 13, color: theme.textHint),
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
              isCollapsed: true,
            ),
          ),
        ),
      ],
    );
  }
}
