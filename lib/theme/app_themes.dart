import 'package:flutter/material.dart';

/// 一套完整的 App 配色主题数据
class AppThemeData {
  final String key;
  final String name;
  final String emoji;

  /// 主色（按钮、强调元素）
  final Color primary;
  final Color primaryLight;
  final Color primaryDark;

  /// 次要色
  final Color secondary;

  /// 点缀色（标签、小图标）
  final Color accent1;
  final Color accent2;

  /// 页面背景
  final Color background;

  /// 卡片背景
  final Color cardBackground;
  final Color cardBorder;

  /// 文字
  final Color textPrimary;
  final Color textSecondary;
  final Color textHint;

  /// 分割线
  final Color divider;

  /// 输入框
  final Color inputBackground;
  final Color inputBorder;
  final Color inputBorderFocused;

  /// 危险/删除
  final Color danger;

  /// FAB 渐变色
  final List<Color> fabGradient;

  /// 3D 按钮阴影色
  final Color shadowColor;

  /// 标签背景色（纯色标签用）
  final Color tagBackground;
  /// 标签文字色（纯色背景用）
  final Color tagText;
  /// 标签文字色（渐变背景用 —— 保证在彩色渐变上可读）
  final Color tagGradientText;

  const AppThemeData({
    required this.key,
    required this.name,
    required this.emoji,
    required this.primary,
    required this.primaryLight,
    required this.primaryDark,
    required this.secondary,
    required this.accent1,
    required this.accent2,
    required this.background,
    required this.cardBackground,
    required this.cardBorder,
    required this.textPrimary,
    required this.textSecondary,
    required this.textHint,
    required this.divider,
    required this.inputBackground,
    required this.inputBorder,
    required this.inputBorderFocused,
    required this.danger,
    required this.fabGradient,
    required this.shadowColor,
    required this.tagBackground,
    required this.tagText,
    required this.tagGradientText,
  });

  /// 预览色块（主题选择面板用）
  List<Color> get previewColors => [primary, secondary, accent1, accent2];
}

/// 所有可用主题
class AppThemes {
  static const all = <AppThemeData>[
    minimalist,
    dopamine,
    youthEnergy,
    naturalCalm,
    sunsetDusk,
    oceanDeep,
  ];

  static AppThemeData byKey(String key) {
    return all.firstWhere(
      (t) => t.key == key,
      orElse: () => minimalist,
    );
  }

  /// ──────────────── 极简黑白 ────────────────
  static const minimalist = AppThemeData(
    key: 'minimalist',
    name: '极简黑白',
    emoji: '⚫',
    primary: Color(0xFF1A1A1A),
    primaryLight: Color(0xFF444444),
    primaryDark: Color(0xFF0A0A0A),
    secondary: Color(0xFF555555),
    accent1: Color(0xFF888888),
    accent2: Color(0xFFAAAAAA),
    background: Color(0xFFF8F8F8),
    cardBackground: Colors.white,
    cardBorder: Color(0xFFEEEEEE),
    textPrimary: Color(0xFF1A1A1A),
    textSecondary: Color(0xFF888888),
    textHint: Color(0xFFCCCCCC),
    divider: Color(0xFFEEEEEE),
    inputBackground: Color(0xFFF8F8F8),
    inputBorder: Color(0xFFEEEEEE),
    inputBorderFocused: Color(0xFF888888),
    danger: Color(0xFFE24B4A),
    fabGradient: [Color(0xFF2A2A2A), Color(0xFF1A1A1A)],
    shadowColor: Color(0x44000000),
    tagBackground: Color(0xFFF5F5F5),
    tagText: Color(0xFF888888),
    tagGradientText: Color(0xFFFFFFFF),
  );

  /// ──────────────── 多巴胺 ────────────────
  static const dopamine = AppThemeData(
    key: 'dopamine',
    name: '多巴胺',
    emoji: '🌈',
    primary: Color(0xFFFF2D78),
    primaryLight: Color(0xFFFF6BA8),
    primaryDark: Color(0xFFCC1A5C),
    secondary: Color(0xFF9B5DE5),
    accent1: Color(0xFFFFB627),
    accent2: Color(0xFF00BBF9),
    background: Color(0xFFFFF5F8),
    cardBackground: Colors.white,
    cardBorder: Color(0xFFFFD6E5),
    textPrimary: Color(0xFF2D1B36),
    textSecondary: Color(0xFF8A6B95),
    textHint: Color(0xFFC4AECB),
    divider: Color(0xFFFFE0EC),
    inputBackground: Color(0xFFFFF0F5),
    inputBorder: Color(0xFFFFD6E5),
    inputBorderFocused: Color(0xFFFF2D78),
    danger: Color(0xFFE24B4A),
    fabGradient: [Color(0xFFFF6BA8), Color(0xFF9B5DE5)],
    shadowColor: Color(0x55FF2D78),
    tagBackground: Color(0xFFFFE8F0),
    tagText: Color(0xFFCC1A5C),
    tagGradientText: Color(0xFFFFFFFF),
  );

  /// ──────────────── 青春活力 ────────────────
  static const youthEnergy = AppThemeData(
    key: 'youth_energy',
    name: '青春活力',
    emoji: '🌿',
    primary: Color(0xFF00C896),
    primaryLight: Color(0xFF4DE3BB),
    primaryDark: Color(0xFF009970),
    secondary: Color(0xFF2D9CDB),
    accent1: Color(0xFFFFD93D),
    accent2: Color(0xFFFF6B6B),
    background: Color(0xFFF0FBF7),
    cardBackground: Colors.white,
    cardBorder: Color(0xFFB8EBD8),
    textPrimary: Color(0xFF1A3A30),
    textSecondary: Color(0xFF5A8A78),
    textHint: Color(0xFFA0C8B8),
    divider: Color(0xFFD0F0E2),
    inputBackground: Color(0xFFEAF8F2),
    inputBorder: Color(0xFFB8EBD8),
    inputBorderFocused: Color(0xFF00C896),
    danger: Color(0xFFE24B4A),
    fabGradient: [Color(0xFF4DE3BB), Color(0xFF2D9CDB)],
    shadowColor: Color(0x5500C896),
    tagBackground: Color(0xFFD8F5EA),
    tagText: Color(0xFF009970),
    tagGradientText: Color(0xFFFFFFFF),
  );

  /// ──────────────── 自然静谧 ────────────────
  static const naturalCalm = AppThemeData(
    key: 'natural_calm',
    name: '自然静谧',
    emoji: '🍂',
    primary: Color(0xFF7D9D9C),
    primaryLight: Color(0xFFA5BFBE),
    primaryDark: Color(0xFF5A7877),
    secondary: Color(0xFFB5A886),
    accent1: Color(0xFFC97B63),
    accent2: Color(0xFF8FA9B8),
    background: Color(0xFFF5F2EC),
    cardBackground: Color(0xFFFAF7F1),
    cardBorder: Color(0xFFE0DACB),
    textPrimary: Color(0xFF3A3528),
    textSecondary: Color(0xFF8A7E68),
    textHint: Color(0xFFBCB09A),
    divider: Color(0xFFE8E2D4),
    inputBackground: Color(0xFFEFEAE0),
    inputBorder: Color(0xFFE0DACB),
    inputBorderFocused: Color(0xFF7D9D9C),
    danger: Color(0xFFC97B63),
    fabGradient: [Color(0xFFA5BFBE), Color(0xFF7D9D9C)],
    shadowColor: Color(0x447D9D9C),
    tagBackground: Color(0xFFE8E2D4),
    tagText: Color(0xFF5A7877),
    tagGradientText: Color(0xFFFFFFFF),
  );

  /// ──────────────── 日落黄昏 ────────────────
  static const sunsetDusk = AppThemeData(
    key: 'sunset_dusk',
    name: '日落黄昏',
    emoji: '🌅',
    primary: Color(0xFFFF7E5F),
    primaryLight: Color(0xFFFFA88A),
    primaryDark: Color(0xFFCC5A3E),
    secondary: Color(0xFFD46A6A),
    accent1: Color(0xFF6A4C93),
    accent2: Color(0xFFFFB627),
    background: Color(0xFFFFF3EE),
    cardBackground: Color(0xFFFFF8F4),
    cardBorder: Color(0xFFFFD9CC),
    textPrimary: Color(0xFF3D2418),
    textSecondary: Color(0xFF9A7260),
    textHint: Color(0xFFCBAE9E),
    divider: Color(0xFFFFE4D8),
    inputBackground: Color(0xFFFFEDE5),
    inputBorder: Color(0xFFFFD9CC),
    inputBorderFocused: Color(0xFFFF7E5F),
    danger: Color(0xFFD46A6A),
    fabGradient: [Color(0xFFFFB627), Color(0xFFFF7E5F), Color(0xFFD46A6A)],
    shadowColor: Color(0x55FF7E5F),
    tagBackground: Color(0xFFFFE4D8),
    tagText: Color(0xFFCC5A3E),
    tagGradientText: Color(0xFFFFFFFF),
  );

  /// ──────────────── 海洋深邃 ────────────────
  static const oceanDeep = AppThemeData(
    key: 'ocean_deep',
    name: '海洋深邃',
    emoji: '🌊',
    primary: Color(0xFF0D7377),
    primaryLight: Color(0xFF2BA0A4),
    primaryDark: Color(0xFF075052),
    secondary: Color(0xFF1A5276),
    accent1: Color(0xFFFF8C61),
    accent2: Color(0xFFF4D8A8),
    background: Color(0xFFEFF6FB),
    cardBackground: Colors.white,
    cardBorder: Color(0xFFBFD8E6),
    textPrimary: Color(0xFF0A2540),
    textSecondary: Color(0xFF5A7A92),
    textHint: Color(0xFFA0B8C8),
    divider: Color(0xFFD5E5EF),
    inputBackground: Color(0xFFE6F0F7),
    inputBorder: Color(0xFFBFD8E6),
    inputBorderFocused: Color(0xFF0D7377),
    danger: Color(0xFFE24B4A),
    fabGradient: [Color(0xFF2BA0A4), Color(0xFF1A5276)],
    shadowColor: Color(0x440D7377),
    tagBackground: Color(0xFFD5E5EF),
    tagText: Color(0xFF075052),
    tagGradientText: Color(0xFFFFFFFF),
  );
}
