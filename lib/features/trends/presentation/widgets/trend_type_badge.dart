import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class TrendTypeBadge extends StatelessWidget {
  final String trendType;

  const TrendTypeBadge({super.key, required this.trendType});

  Color get _color {
    switch (trendType.toUpperCase()) {
      case 'RISING':
        return AppColors.rising;
      case 'STABLE':
        return AppColors.stable;
      case 'DECLINING':
        return AppColors.declining;
      case 'CRITICAL':
        return AppColors.critical;
      default:
        return AppColors.stable;
    }
  }

  String get _label {
    switch (trendType.toUpperCase()) {
      case 'RISING':
        return 'Rising';
      case 'STABLE':
        return 'Stable';
      case 'DECLINING':
        return 'Declining';
      case 'CRITICAL':
        return 'Critical';
      default:
        return trendType;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: _color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: _color.withValues(alpha: 0.5)),
      ),
      child: Text(
        _label,
        style: TextStyle(
          color: _color,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
