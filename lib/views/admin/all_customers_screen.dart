import 'package:flutter/material.dart';
import '../../controllers/user_controller.dart';
//import '../../models/user_model.dart';
import 'package:provider/provider.dart';

class AllCustomersScreen extends StatelessWidget {
  const AllCustomersScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => UserController()..loadCustomers(),
      child: Scaffold(
        appBar: AppBar(title: const Text('All Customers')),
        body: Consumer<UserController>(
          builder: (context, userController, _) {
            if (userController.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (userController.customers.isEmpty) {
              return const Center(child: Text('No customers found'));
            }
            return ListView.builder(
              itemCount: userController.customers.length,
              itemBuilder: (context, index) {
                final customer = userController.customers[index];
                return ListTile(
                  title: Text(customer.name),
                  subtitle: Text(customer.email),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
