import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../models/ticket_model.dart';
import '../../controllers/ticket_controller.dart';
import '../../widgets/status_chip.dart';
import '../../widgets/priority_badge.dart';
import '../../utils/constants.dart';

class TicketManagementScreen extends StatefulWidget {
  final TicketModel ticket;

  const TicketManagementScreen({
    Key? key,
    required this.ticket,
  }) : super(key: key);

  @override
  State<TicketManagementScreen> createState() => _TicketManagementScreenState();
}

class _TicketManagementScreenState extends State<TicketManagementScreen> {
  late String _selectedStatus;
  String? _selectedAgentId;
  final _statusNoteController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _selectedStatus = widget.ticket.status;
    _selectedAgentId = widget.ticket.assignedTo;
    _statusNoteController.text = widget.ticket.statusNote;
    // Use the provider's TicketController to load agents
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<TicketController>(context, listen: false).loadAgents();
    });
  }

  @override
  void dispose() {
    _statusNoteController.dispose();
    super.dispose();
  }

  Future<void> _updateTicket() async {
    final ticketController =
        Provider.of<TicketController>(context, listen: false);
    final success = await ticketController.updateTicketStatus(
      ticketId: widget.ticket.ticketId,
      status: _selectedStatus,
      statusNote: _statusNoteController.text.trim(),
    );

    if (mounted && success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ticket updated successfully')),
      );
      Navigator.of(context).pop();
    }
  }

  Future<void> _assignTicket() async {
    if (_selectedAgentId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select an agent')),
      );
      return;
    }

    final ticketController =
        Provider.of<TicketController>(context, listen: false);
    final success = await ticketController.assignTicket(
      ticketId: widget.ticket.ticketId,
      agentId: _selectedAgentId!,
    );

    if (mounted && success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ticket assigned successfully')),
      );
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Ticket'),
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
              'Assign to Agent',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Consumer<TicketController>(
              builder: (context, ticketController, _) {
                if (ticketController.agents.isEmpty) {
                  return Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.amber[50],
                      border: Border.all(color: Colors.amber[200]!),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'No agents available',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  );
                }

                return Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey[300]!),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: DropdownButton<String>(
                    value: _selectedAgentId,
                    isExpanded: true,
                    underline: const SizedBox(),
                    hint: const Text('Select agent'),
                    items: [
                      const DropdownMenuItem<String>(
                        value: null,
                        child: Text('Select agent'),
                      ),
                      ...ticketController.agents.map((agent) {
                        return DropdownMenuItem<String>(
                          value: agent.userId,
                          child: Text(agent.name),
                        );
                      }).toList(),
                    ],
                    onChanged: (value) {
                      setState(() => _selectedAgentId = value);
                    },
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _assignTicket,
                icon: const Icon(Icons.assignment_ind),
                label: const Text('Assign Ticket'),
              ),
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
                hintText: 'Add internal notes',
                prefixIcon: const Icon(Icons.note),
              ),
              maxLines: 4,
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _updateTicket,
                child: const Text('Update Status'),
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
