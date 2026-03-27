import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/ticket_controller.dart';
import '../../widgets/ticket_card.dart';
import '../../utils/constants.dart';
import 'ticket_management_screen.dart';
import 'add_agent_screen.dart';
import 'all_customers_screen.dart';
import 'all_agents_screen.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({Key? key}) : super(key: key);

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  late TicketController _ticketController;
  String _selectedStatus = '';

  @override
  void initState() {
    super.initState();
    _initializeTickets();
  }

  void _initializeTickets() {
    final authController = context.read<AuthController>();
    _ticketController = TicketController();
    _ticketController.loadTickets(
      authController.currentUser?.userId ?? '',
      'admin',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              _showLogoutDialog();
            },
          ),
        ],
      ),
      body: ChangeNotifierProvider.value(
        value: _ticketController,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) =>
                                  // Import these screens at the top
                                  // all_customers_screen.dart
                                  // all_agents_screen.dart
                                  // Add imports if missing
                                  // ignore: prefer_const_constructors
                                  AllCustomersScreen(),
                            ),
                          );
                        },
                        child: const Text('All Customers'),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => AllAgentsScreen(),
                            ),
                          );
                        },
                        child: const Text('All Agents'),
                      ),
                    ],
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: AppConstants.statusList.map((status) {
                          final isSelected = _selectedStatus == status;
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: FilterChip(
                              label: Text(
                                status.replaceAll('_', ' ').toUpperCase(),
                              ),
                              selected: isSelected,
                              onSelected: (selected) {
                                setState(() {
                                  _selectedStatus = selected ? status : '';
                                  _ticketController
                                      .filterTickets(_selectedStatus);
                                });
                              },
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Consumer<TicketController>(
                builder: (context, ticketController, _) {
                  if (ticketController.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (ticketController.tickets.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.assignment_outlined,
                            size: 80,
                            color: Colors.grey[400],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No tickets',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: ticketController.tickets.length,
                    itemBuilder: (context, index) {
                      final ticket = ticketController.tickets[index];
                      return TicketCard(
                        ticket: ticket,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) =>
                                  TicketManagementScreen(ticket: ticket),
                            ),
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const AddAgentScreen(),
            ),
          );
        },
        child: const Icon(Icons.person_add),
      ),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<AuthController>().logout();
              Navigator.of(context).pushReplacementNamed('/login');
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}
