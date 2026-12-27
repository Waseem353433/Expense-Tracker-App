import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class WeeklyBarChart extends StatelessWidget {
  final List<double> dailyValues;

  const WeeklyBarChart({super.key, required this.dailyValues});

  @override
  Widget build(BuildContext context) {
    const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    final maxVal = dailyValues.reduce((a, b) => a > b ? a : b);
    final todayIndex = DateTime.now().weekday - 1;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(7, (index) {
          final val = dailyValues[index];
          final ratio = maxVal > 0 ? (val / maxVal).clamp(0.15, 1.0) : 0.25;
          final isHighlighted = index == todayIndex;

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 24,
                height: 95 * ratio,
                decoration: BoxDecoration(
                  color: isHighlighted ? AppColors.primary : AppColors.primaryMuted,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                days[index],
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: isHighlighted ? FontWeight.bold : FontWeight.w500,
                  color: isHighlighted ? AppColors.primary : AppColors.textSecondary,
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
