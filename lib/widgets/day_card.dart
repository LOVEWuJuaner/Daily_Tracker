import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/day_entry.dart';
import '../theme/app_themes.dart';
import 'neumorphic_3d.dart';

class DayCard extends StatelessWidget {
  final DayEntry entry;
  final AppThemeData theme;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const DayCard({
    super.key,
    required this.entry,
    required this.theme,
    required this.onTap,
    required this.onDelete,
  });

  AppThemeData get t => theme;

  String _weekday(String date) {
    final d = DateTime.parse(date);
    const weeks = ['一', '二', '三', '四', '五', '六', '日'];
    return '星期${weeks[d.weekday - 1]}';
  }

  String _formatDate(String date) {
    final d = DateTime.parse(date);
    return DateFormat('M月d日').format(d);
  }

  @override
  Widget build(BuildContext context) {
    return Neo3DCard(
      backgroundColor: t.cardBackground,
      borderColor: t.cardBorder,
      shadowColor: t.shadowColor,
      onTap: onTap,
      child: Row(
        children: [
          // 左侧渐变色条 —— 立体装饰
          Container(
            width: 4,
            height: 44,
            margin: const EdgeInsets.only(right: 14),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [t.primaryLight, t.primary, t.primaryDark],
              ),
              borderRadius: BorderRadius.circular(2),
              boxShadow: [
                BoxShadow(
                  color: t.shadowColor,
                  offset: const Offset(0, 2),
                  blurRadius: 4,
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _formatDate(entry.date),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: t.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  _weekday(entry.date),
                  style: TextStyle(fontSize: 13, color: t.textSecondary),
                ),
                if (entry.wakeUpTime.isNotEmpty ||
                    entry.sleepTime.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      if (entry.wakeUpTime.isNotEmpty)
                        Neo3DTag(
                          text: '起 ${entry.wakeUpTime}',
                          backgroundColor: t.tagBackground,
                          textColor: t.tagText,
                          gradientColors: [t.primaryLight, t.primary],
                          gradientTextColor: t.tagGradientText,
                        ),
                      if (entry.wakeUpTime.isNotEmpty &&
                          entry.sleepTime.isNotEmpty)
                        const SizedBox(width: 8),
                      if (entry.sleepTime.isNotEmpty)
                        Neo3DTag(
                          text: '眠 ${entry.sleepTime}',
                          backgroundColor: t.tagBackground,
                          textColor: t.tagText,
                          gradientColors: [t.secondary, t.primaryDark],
                          gradientTextColor: t.tagGradientText,
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          // 3D 删除按钮
          Neo3DIconButton(
            icon: Icons.delete_outline,
            iconSize: 16,
            size: 32,
            gradientColors: [t.danger.withValues(alpha: 0.15), t.danger.withValues(alpha: 0.25)],
            shadowColor: t.danger.withValues(alpha: 0.2),
            iconColor: t.danger,
            onPressed: onDelete,
          ),
          const SizedBox(width: 4),
          Icon(Icons.chevron_right, size: 20, color: t.textHint),
        ],
      ),
    );
  }
}
