import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/ticket_model.dart';
import '../../controllers/ticket_controller.dart';
import '../../widgets/status_chip.dart';
import '../../widgets/priority_badge.dart';
import '../../utils/constants.dart';

class AgentTicketDetailScreen extends StatefulWidget {
  final TicketModel ticket;

  const AgentTicketDetailScreen({
    Key? key,
    required this.ticket,
  }) : super(key: key);

  @override
  State<AgentTicketDetailScreen> createState() =>
      _AgentTicketDetailScreenState();
}

class _AgentTicketDetailScreenState extends State<AgentTicketDetailScreen> {
  late String _selectedStatus;
  final _statusNoteController = TextEditingController();
  late TicketController _ticketController;

  @override
  void initState() {
    super.initState();
    _selectedStatus = widget.ticket.status;
    _statusNoteController.text = widget.ticket.statusNote;
    _ticketController = TicketController();
  }

  @override
  void dispose() {
    _statusNoteController.dispose();
    super.dispose();
  }

  Future<void> _updateTicket() async {
    final success = await _ticketController.updateTicketStatus(
      ticketId: widget.ticket.ticketId,
      status: _selectedStatus,
      statusNote: _statusNoteController.text.trim(),
    );

    if (mounted) {
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Ticket updated successfully')),
        );
        Navigator.of(context).pop();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_ticketController.errorMessage ?? 'Failed to update'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ticket Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    widget.ticket.title,
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                StatusChip(status: widget.ticket.status),
                const SizedBox(width: 12),
                PriorityBadge(priority: widget.ticket.priority),
              ],
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Ticket ID',
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.ticket.ticketId,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Description',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              widget.ticket.description,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 32),
            Divider(color: Colors.grey[300]),
            const SizedBox(height: 24),
            Text(
              'Update Status',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: DropdownButton<String>(
                value: _selectedStatus,
                isExpanded: true,
                underline: const SizedBox(),
                items: AppConstants.statusList.map((status) {
                  return DropdownMenuItem(
                    value: status,
                    child: Text(
                      status.replaceAll('_', ' ').toUpperCase(),
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _selectedStatus = value);
                  }
                },
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Status Note',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _statusNoteController,
              decoration: InputDecoration(
                hintText: 'Add update notes for customer',
                prefixIcon: const Icon(Icons.note),
              ),
              maxLines: 4,
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _updateTicket,
                child: const Text('Update Ticket'),
              ),
            ),
            const SizedBox(height: 24),
            Divider(color: Colors.grey[300]),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Created At',
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      DateFormat('MMM dd, yyyy - HH:mm')
                          .format(widget.ticket.createdAt),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Updated At',
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      DateFormat('MMM dd, yyyy - HH:mm')
                          .format(widget.ticket.updatedAt),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
