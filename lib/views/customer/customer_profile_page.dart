import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/auth_controller.dart';
import '../../models/user_model.dart';

class CustomerProfilePage extends StatelessWidget {
  const CustomerProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final authController = Provider.of<AuthController>(context, listen: false);
    final UserModel? user = authController.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
      ),
      body: user == null
          ? const Center(child: Text('No user data found.'))
          : Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: CircleAvatar(
                      radius: 40,
                      child: Text(
                        user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
                        style: const TextStyle(fontSize: 36),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text('Name:', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(user.name),
                  const SizedBox(height: 16),
                  Text('Email:', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(user.email),
                  const SizedBox(height: 16),
                  Text('Role:', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(user.role),
                  const SizedBox(height: 16),
                  Text('Joined:',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(user.createdAt.toLocal().toString().split(' ')[0]),
                ],
              ),
            ),
    );
  }
}
