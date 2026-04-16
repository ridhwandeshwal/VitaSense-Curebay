import 'package:flutter/material.dart';
import '../constants/colors.dart';

class StatusBadge extends StatelessWidget {
  final String risk;
  final EdgeInsets? margin;

  const StatusBadge({super.key, required this.risk, this.margin});

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color text;

    switch (risk.toLowerCase()) {
      case 'emergency':
        bg = AppColors.emergency.withOpacity(0.1);
        text = AppColors.emergency;
        break;
      case 'urgent':
        bg = AppColors.urgent.withOpacity(0.1);
        text = AppColors.urgent;
        break;
      case 'normal':
      case 'safe':
        bg = AppColors.safe.withOpacity(0.1);
        text = AppColors.safe;
        break;
      default:
        bg = Colors.grey.withOpacity(0.1);
        text = Colors.grey;
    }

    return Container(
      margin: margin,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        risk.toUpperCase(),
        style: TextStyle(
          color: text,
          fontSize: 9,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}
