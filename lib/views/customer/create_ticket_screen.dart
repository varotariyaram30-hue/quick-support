import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/ticket_controller.dart';
import '../../utils/constants.dart';

class CreateTicketScreen extends StatefulWidget {
  const CreateTicketScreen({Key? key}) : super(key: key);

  @override
  State<CreateTicketScreen> createState() => _CreateTicketScreenState();
}

class _CreateTicketScreenState extends State<CreateTicketScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  String _selectedPriority = 'medium';

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _createTicket() async {
    print('Creating ticket for userId: '
        '${context.read<AuthController>().currentUser?.userId}');
    if (_validateInputs()) {
      final authController = context.read<AuthController>();
      final ticketController = context.read<TicketController>();
      final userId = authController.currentUser?.userId ?? '';
      print('CreateTicketScreen: creating ticket for userId: $userId');

      final ticketId = await ticketController.createTicket(
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        priority: _selectedPriority,
        userId: userId,
      );

      if (mounted) {
        if (ticketId != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Ticket created successfully')),
          );
          Navigator.of(context).pop();
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text(ticketController.errorMessage ??
                    'Failed to create ticket')),
          );
        }
      }
    }
  }

  bool _validateInputs() {
    if (_titleController.text.isEmpty) {
      _showError(AppConstants.errorEmptyTitle);
      return false;
    }
    if (_descriptionController.text.isEmpty) {
      _showError(AppConstants.errorEmptyDescription);
      return false;
    }
    return true;
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Theme.of(context).colorScheme.error,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Ticket'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ticket Title',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                hintText: 'Enter ticket title',
                prefixIcon: const Icon(Icons.subject),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Description',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _descriptionController,
              decoration: InputDecoration(
                hintText: 'Describe your issue',
                prefixIcon: const Icon(Icons.description),
              ),
              maxLines: 6,
            ),
            const SizedBox(height: 24),
            Text(
              'Priority',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: DropdownButton<String>(
                value: _selectedPriority,
                isExpanded: true,
                underline: const SizedBox(),
                items: AppConstants.priorityList.map((priority) {
                  return DropdownMenuItem(
                    value: priority,
                    child:
                        Text(priority[0].toUpperCase() + priority.substring(1)),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _selectedPriority = value);
                  }
                },
              ),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _createTicket,
                child: const Text('Create Ticket'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
