import 'package:flutter/material.dart';
import '../utils/theme.dart';

class StatusChip extends StatelessWidget {
  final String status;

  const StatusChip({
    Key? key,
    required this.status,
  }) : super(key: key);

  Color _getStatusColor() {
    switch (status.toLowerCase()) {
      case 'open':
        return AppTheme.statusOpenColor;
      case 'in_progress':
        return AppTheme.statusInProgressColor;
      case 'resolved':
        return AppTheme.statusResolvedColor;
      case 'closed':
        return AppTheme.statusClosedColor;
      default:
        return AppTheme.textSecondaryColor;
    }
  }

  String _getStatusLabel() {
    switch (status.toLowerCase()) {
      case 'open':
        return 'Open';
      case 'in_progress':
        return 'In Progress';
      case 'resolved':
        return 'Resolved';
      case 'closed':
        return 'Closed';
      default:
        return status;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: _getStatusColor().withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        _getStatusLabel(),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: _getStatusColor(),
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}
