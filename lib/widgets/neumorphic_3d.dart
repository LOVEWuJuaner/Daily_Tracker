import 'package:flutter/material.dart';
import '../theme/app_themes.dart';

// ═══════════════════════════════════════════════════════════
//  3D 立体感组件库
//  通过渐变 + 双层阴影 + 高光 + 按压动画实现立体效果
// ═══════════════════════════════════════════════════════════

/// 3D 立体按钮 —— 用于主要操作（如 FAB、确认按钮）
class Neo3DButton extends StatefulWidget {
  final VoidCallback? onPressed;
  final Widget child;
  final List<Color> gradientColors;
  final Color shadowColor;
  final double size;
  final double borderRadius;
  final bool circular;

  const Neo3DButton({
    super.key,
    required this.onPressed,
    required this.child,
    required this.gradientColors,
    required this.shadowColor,
    this.size = 56,
    this.borderRadius = 18,
    this.circular = false,
  });

  @override
  State<Neo3DButton> createState() => _Neo3DButtonState();
}

class _Neo3DButtonState extends State<Neo3DButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  bool _pressed = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails _) {
    setState(() => _pressed = true);
    _ctrl.forward();
  }

  void _onTapUp(TapUpDetails _) {
    setState(() => _pressed = false);
    _ctrl.reverse();
    widget.onPressed?.call();
  }

  void _onTapCancel() {
    setState(() => _pressed = false);
    _ctrl.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final pressed = _pressed;
    final radius = widget.circular
        ? widget.size / 2
        : widget.borderRadius;

    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: AnimatedScale(
        scale: pressed ? 0.92 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 100),
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: pressed
                  ? [
                      widget.gradientColors.last,
                      widget.gradientColors.first,
                    ]
                  : widget.gradientColors,
            ),
            boxShadow: [
              // 底部投影 —— 立体感来源
              BoxShadow(
                color: widget.shadowColor,
                offset: Offset(0, pressed ? 2 : 6),
                blurRadius: pressed ? 4 : 12,
                spreadRadius: 0,
              ),
              // 顶部高光
              BoxShadow(
                color: Colors.white.withValues(alpha: 0.35),
                offset: const Offset(0, -1),
                blurRadius: 0,
                spreadRadius: 0,
              ),
            ],
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(radius),
              border: Border(
                top: BorderSide(
                  color: Colors.white.withValues(alpha: 0.25),
                  width: 1,
                ),
              ),
            ),
            child: Center(child: widget.child),
          ),
        ),
      ),
    );
  }
}

/// 3D 立体图标按钮 —— 用于导航/操作图标
class Neo3DIconButton extends StatefulWidget {
  final VoidCallback? onPressed;
  final IconData icon;
  final double iconSize;
  final List<Color> gradientColors;
  final Color shadowColor;
  final Color iconColor;
  final double size;
  final bool circular;

  const Neo3DIconButton({
    super.key,
    required this.onPressed,
    required this.icon,
    required this.gradientColors,
    required this.shadowColor,
    this.iconColor = Colors.white,
    this.iconSize = 20,
    this.size = 40,
    this.circular = true,
  });

  @override
  State<Neo3DIconButton> createState() => _Neo3DIconButtonState();
}

class _Neo3DIconButtonState extends State<Neo3DIconButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onPressed?.call();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.88 : 1.0,
        duration: const Duration(milliseconds: 80),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 80),
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            shape: widget.circular ? BoxShape.circle : BoxShape.rectangle,
            borderRadius:
                widget.circular ? null : BorderRadius.circular(12),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: _pressed
                  ? [
                      widget.gradientColors.last,
                      widget.gradientColors.first,
                    ]
                  : widget.gradientColors,
            ),
            boxShadow: [
              BoxShadow(
                color: widget.shadowColor,
                offset: Offset(0, _pressed ? 1 : 3),
                blurRadius: _pressed ? 2 : 6,
              ),
              BoxShadow(
                color: Colors.white.withValues(alpha: 0.3),
                offset: const Offset(0, -0.5),
                blurRadius: 0,
              ),
            ],
          ),
          child: Icon(
            widget.icon,
            size: widget.iconSize,
            color: widget.iconColor,
            shadows: [
              Shadow(
                color: Colors.black.withValues(alpha: 0.3),
                offset: const Offset(0, 1),
                blurRadius: 1,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 3D 立体卡片容器 —— 给卡片增加立体阴影
class Neo3DCard extends StatelessWidget {
  final Widget child;
  final Color backgroundColor;
  final Color borderColor;
  final Color shadowColor;
  final double borderRadius;
  final EdgeInsets margin;
  final EdgeInsets padding;
  final VoidCallback? onTap;

  const Neo3DCard({
    super.key,
    required this.child,
    required this.backgroundColor,
    required this.borderColor,
    required this.shadowColor,
    this.borderRadius = 14,
    this.margin = const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
    this.padding = const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        margin: margin,
        padding: padding,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(color: borderColor, width: 1),
          boxShadow: [
            BoxShadow(
              color: shadowColor,
              offset: const Offset(0, 4),
              blurRadius: 12,
              spreadRadius: 0,
            ),
            BoxShadow(
              color: Colors.white.withValues(alpha: 0.6),
              offset: const Offset(0, -1),
              blurRadius: 0,
            ),
          ],
        ),
        child: child,
      ),
    );
  }
}

/// 3D 立体小标签
class Neo3DTag extends StatelessWidget {
  final String text;
  final Color backgroundColor;
  final Color textColor;
  final List<Color>? gradientColors;
  /// 渐变背景时的文字颜色（默认白色，保证在彩色渐变上可读）
  final Color? gradientTextColor;

  const Neo3DTag({
    super.key,
    required this.text,
    required this.backgroundColor,
    required this.textColor,
    this.gradientColors,
    this.gradientTextColor,
  });

  @override
  Widget build(BuildContext context) {
    // 渐变模式：使用白色/浅色文字 + 微阴影确保可读
    final useGradient = gradientColors != null;
    final effectiveColor = useGradient
        ? (gradientTextColor ?? Colors.white)
        : textColor;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        gradient: useGradient
            ? LinearGradient(
                colors: gradientColors!,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
        color: useGradient ? null : backgroundColor,
        borderRadius: BorderRadius.circular(8),
        boxShadow: useGradient
            ? [
                BoxShadow(
                  color: gradientColors!.last.withValues(alpha: 0.3),
                  offset: const Offset(0, 2),
                  blurRadius: 4,
                ),
              ]
            : null,
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: effectiveColor,
          shadows: useGradient
              ? [
                  Shadow(
                    color: Colors.black.withValues(alpha: 0.25),
                    offset: const Offset(0, 1),
                    blurRadius: 2,
                  ),
                ]
              : null,
        ),
      ),
    );
  }
}

/// 3D 立体复选框
class Neo3DCheckbox extends StatefulWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;
  final Color activeColor;
  final Color borderColor;

  const Neo3DCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    required this.activeColor,
    required this.borderColor,
  });

  @override
  State<Neo3DCheckbox> createState() => _Neo3DCheckboxState();
}

class _Neo3DCheckboxState extends State<Neo3DCheckbox> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => widget.onChanged(!widget.value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 22,
        height: 22,
        decoration: BoxDecoration(
          gradient: widget.value
              ? LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    widget.activeColor,
                    Color.lerp(widget.activeColor, Colors.black, 0.2)!,
                  ],
                )
              : null,
          color: widget.value ? null : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: widget.value ? widget.activeColor : widget.borderColor,
            width: 2,
          ),
          boxShadow: widget.value
              ? [
                  BoxShadow(
                    color: widget.activeColor.withValues(alpha: 0.4),
                    offset: const Offset(0, 2),
                    blurRadius: 4,
                  ),
                ]
              : null,
        ),
        child: widget.value
            ? const Icon(
                Icons.check,
                size: 14,
                color: Colors.white,
              )
            : null,
      ),
    );
  }
}

/// 辅助：从 AppThemeData 构建渐变色列表
List<Color> themeGradient(AppThemeData t) {
  return [t.primaryLight, t.primary, t.primaryDark];
}

/// 辅助：从 AppThemeData 构建淡渐变色列表（用于次要按钮）
List<Color> themeGradientLight(AppThemeData t) {
  return [t.primaryLight, t.primary];
}
