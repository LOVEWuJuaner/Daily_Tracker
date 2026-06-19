import 'package:flutter/material.dart';
import '../models/task_row.dart';
import '../theme/app_themes.dart';
import 'neumorphic_3d.dart';

class TaskTable extends StatefulWidget {
  final String title;
  final List<TaskRow> rows;
  final ValueChanged<List<TaskRow>> onChanged;
  final AppThemeData theme;

  const TaskTable({
    super.key,
    required this.title,
    required this.rows,
    required this.onChanged,
    required this.theme,
  });

  @override
  State<TaskTable> createState() => _TaskTableState();
}

class _TaskTableState extends State<TaskTable> {
  bool _expanded = true;
  late List<TaskRow> _rows;
  final List<TextEditingController> _thingControllers = [];
  final List<TextEditingController> _timeControllers = [];

  AppThemeData get t => widget.theme;

  @override
  void initState() {
    super.initState();
    _rows = List.from(widget.rows);
    _syncControllers();
  }

  void _syncControllers() {
    for (final c in _thingControllers) {
      c.dispose();
    }
    for (final c in _timeControllers) {
      c.dispose();
    }
    _thingControllers.clear();
    _timeControllers.clear();
    for (final row in _rows) {
      _thingControllers.add(TextEditingController(text: row.thing));
      _timeControllers.add(TextEditingController(text: row.estimatedTime));
    }
  }

  void _addRow() {
    setState(() {
      _rows.add(TaskRow());
      _thingControllers.add(TextEditingController());
      _timeControllers.add(TextEditingController());
    });
    widget.onChanged(List.from(_rows));
  }

  void _removeRow(int index) {
    if (_rows.length <= 1) return;
    setState(() {
      _rows.removeAt(index);
      _thingControllers[index].dispose();
      _timeControllers[index].dispose();
      _thingControllers.removeAt(index);
      _timeControllers.removeAt(index);
    });
    widget.onChanged(List.from(_rows));
  }

  void _onThingChanged(int index, String value) {
    _rows[index] = _rows[index].copyWith(thing: value);
    widget.onChanged(List.from(_rows));
  }

  void _onTimeChanged(int index, String value) {
    _rows[index] = _rows[index].copyWith(estimatedTime: value);
    widget.onChanged(List.from(_rows));
  }

  void _onDoneChanged(int index, bool value) {
    setState(() {
      _rows[index] = _rows[index].copyWith(completed: value);
    });
    widget.onChanged(List.from(_rows));
  }

  @override
  void dispose() {
    for (final c in _thingControllers) {
      c.dispose();
    }
    for (final c in _timeControllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ─── 标题行（可折叠）───
        GestureDetector(
          onTap: () => setState(() => _expanded = !_expanded),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              children: [
                // 3D 小圆点装饰
                Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.only(right: 8),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [t.primaryLight, t.primary],
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: t.shadowColor,
                        offset: const Offset(0, 1),
                        blurRadius: 2,
                      ),
                    ],
                  ),
                ),
                Text(
                  widget.title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: t.textPrimary,
                  ),
                ),
                const SizedBox(width: 6),
                Icon(
                  _expanded
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  size: 16,
                  color: t.textSecondary,
                ),
              ],
            ),
          ),
        ),
        if (_expanded) ...[
          _buildHeader(),
          Divider(height: 1, color: t.divider),
          ..._rows.asMap().entries.map((e) => _buildRow(e.key)),
          const SizedBox(height: 6),
          // ─── 3D 添加行按钮 ───
          GestureDetector(
            onTap: _addRow,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
              margin: const EdgeInsets.symmetric(vertical: 4),
              decoration: BoxDecoration(
                color: t.inputBackground,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: t.shadowColor,
                    offset: const Offset(0, 2),
                    blurRadius: 4,
                  ),
                  BoxShadow(
                    color: Colors.white.withValues(alpha: 0.5),
                    offset: const Offset(0, -0.5),
                    blurRadius: 0,
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [t.primaryLight, t.primary],
                      ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: t.shadowColor,
                          offset: const Offset(0, 1),
                          blurRadius: 2,
                        ),
                      ],
                    ),
                    child: const Icon(Icons.add,
                        size: 12, color: Colors.white),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '添加一行',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: t.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
        Divider(height: 24, color: t.divider.withValues(alpha: 0.5)),
      ],
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            flex: 5,
            child: Text(
              '事情',
              style: TextStyle(fontSize: 11, color: t.textSecondary),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              '预计时间',
              style: TextStyle(fontSize: 11, color: t.textSecondary),
            ),
          ),
          SizedBox(
            width: 48,
            child: Text(
              '完成',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 11, color: t.textSecondary),
            ),
          ),
          const SizedBox(width: 28),
        ],
      ),
    );
  }

  Widget _buildRow(int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(
            flex: 5,
            child: TextField(
              controller: _thingControllers[index],
              onChanged: (v) => _onThingChanged(index, v),
              style: TextStyle(fontSize: 13, color: t.textPrimary),
              decoration: _inputDeco(''),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            flex: 3,
            child: TextField(
              controller: _timeControllers[index],
              onChanged: (v) => _onTimeChanged(index, v),
              style: TextStyle(fontSize: 13, color: t.textPrimary),
              decoration: _inputDeco(''),
            ),
          ),
          SizedBox(
            width: 48,
            child: Center(
              child: Neo3DCheckbox(
                value: _rows[index].completed,
                onChanged: (v) => _onDoneChanged(index, v ?? false),
                activeColor: t.primary,
                borderColor: t.inputBorder,
              ),
            ),
          ),
          SizedBox(
            width: 28,
            child: Neo3DIconButton(
              icon: Icons.remove,
              iconSize: 12,
              size: 26,
              gradientColors: [
                t.danger.withValues(alpha: 0.1),
                t.danger.withValues(alpha: 0.2),
              ],
              shadowColor: t.danger.withValues(alpha: 0.15),
              iconColor: t.danger,
              onPressed: () => _removeRow(index),
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDeco(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: t.textHint, fontSize: 13),
      isDense: true,
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      enabledBorder: OutlineInputBorder(
        borderRadius: const BorderRadius.all(Radius.circular(6)),
        borderSide: BorderSide(color: t.inputBorder, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: const BorderRadius.all(Radius.circular(6)),
        borderSide: BorderSide(color: t.inputBorderFocused, width: 1.5),
      ),
      filled: true,
      fillColor: t.inputBackground,
    );
  }
}
