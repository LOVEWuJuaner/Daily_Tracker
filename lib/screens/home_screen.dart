import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/day_entry.dart';
import '../services/storage_service.dart';
import '../theme/app_themes.dart';
import '../widgets/day_card.dart';
import '../widgets/neumorphic_3d.dart';
import '../widgets/theme_picker_sheet.dart';
import 'diary_screen.dart';

class HomeScreen extends StatefulWidget {
  final AppThemeData theme;
  final ValueChanged<String> onThemeChange;

  const HomeScreen({
    super.key,
    required this.theme,
    required this.onThemeChange,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _storage = StorageService();
  List<DayEntry> _days = [];

  AppThemeData get t => widget.theme;

  @override
  void initState() {
    super.initState();
    _loadDays();
  }

  Future<void> _loadDays() async {
    final days = await _storage.getAllDays();
    setState(() => _days = days);
  }

  Future<void> _createToday() async {
    try {
      final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
      var entry = await _storage.getDay(today);
      if (entry == null) {
        entry = DayEntry(date: today);
        await _storage.saveDay(entry);
      }
      if (!mounted) return;
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DiaryScreen(date: today, theme: t),
        ),
      );
      _loadDays();
    } catch (e, st) {
      print('Error in _createToday: $e');
      print(st);
    }
  }

  Future<void> _openDay(String date) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DiaryScreen(date: date, theme: t),
      ),
    );
    _loadDays();
  }

  Future<void> _deleteDay(String date) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          '删除记录',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: t.textPrimary,
          ),
        ),
        content: Text(
          '确认删除这一天的记录？',
          style: TextStyle(fontSize: 14, color: t.textPrimary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(
              '取消',
              style: TextStyle(fontSize: 14, color: t.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              '删除',
              style: TextStyle(fontSize: 14, color: t.danger),
            ),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await _storage.deleteDay(date);
      _loadDays();
    }
  }

  void _openThemePicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => ThemePickerSheet(
        currentKey: t.key,
        onSelected: (key) {
          widget.onThemeChange(key);
          // 主题切换后需要刷新整个页面
          setState(() {});
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: t.background,
      appBar: AppBar(
        backgroundColor: t.background,
        elevation: 0,
        title: Text(
          '我的日记',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: t.textPrimary,
          ),
        ),
        centerTitle: false,
        actions: [
          // ─── 主题切换按钮 ───
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Neo3DIconButton(
              icon: Icons.palette_outlined,
              iconSize: 20,
              size: 40,
              gradientColors: [t.primaryLight, t.primary],
              shadowColor: t.shadowColor,
              iconColor: Colors.white,
              onPressed: _openThemePicker,
            ),
          ),
        ],
      ),
      body: _days.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // 3D 立体空状态图标
                  Neo3DIconButton(
                    icon: Icons.article_outlined,
                    iconSize: 28,
                    size: 64,
                    gradientColors: [t.primaryLight, t.primary],
                    shadowColor: t.shadowColor,
                    iconColor: Colors.white,
                    onPressed: () {},
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '还没有记录',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: t.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '点击右下角按钮开始记录今天',
                    style: TextStyle(fontSize: 13, color: t.textHint),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 12),
              itemCount: _days.length,
              itemBuilder: (context, index) {
                final day = _days[index];
                return DayCard(
                  entry: day,
                  theme: t,
                  onTap: () => _openDay(day.date),
                  onDelete: () => _deleteDay(day.date),
                );
              },
            ),
      // ─── 3D 立体 FAB ───
      floatingActionButton: Neo3DButton(
        size: 60,
        circular: true,
        gradientColors: t.fabGradient,
        shadowColor: t.shadowColor,
        onPressed: () async {
          await _createToday();
        },
        child: const Icon(Icons.add, size: 28, color: Colors.white),
      ),
    );
  }
}
