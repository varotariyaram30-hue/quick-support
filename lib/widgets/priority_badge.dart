import 'package:flutter/material.dart';
import '../utils/theme.dart';

class PriorityBadge extends StatelessWidget {
  final String priority;

  const PriorityBadge({
    Key? key,
    required this.priority,
  }) : super(key: key);

  Color _getPriorityColor() {
    switch (priority.toLowerCase()) {
      case 'low':
        return AppTheme.priorityLowColor;
      case 'medium':
        return AppTheme.priorityMediumColor;
      case 'high':
        return AppTheme.priorityHighColor;
      default:
        return AppTheme.textSecondaryColor;
    }
  }

  String _getPriorityLabel() {
    return priority[0].toUpperCase() + priority.substring(1).toLowerCase();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: _getPriorityColor().withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        _getPriorityLabel(),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: _getPriorityColor(),
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}
