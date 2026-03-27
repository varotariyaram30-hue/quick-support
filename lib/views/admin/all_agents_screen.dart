import 'package:flutter/material.dart';
import '../../controllers/user_controller.dart';
//import '../../models/user_model.dart';
import 'package:provider/provider.dart';

class AllAgentsScreen extends StatelessWidget {
  const AllAgentsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => UserController()..loadAgents(),
      child: Scaffold(
        appBar: AppBar(title: const Text('All Agents')),
        body: Consumer<UserController>(
          builder: (context, userController, _) {
            if (userController.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (userController.agents.isEmpty) {
              return const Center(child: Text('No agents found'));
            }
            return ListView.builder(
              itemCount: userController.agents.length,
              itemBuilder: (context, index) {
                final agent = userController.agents[index];
                return ListTile(
                  title: Text(agent.name),
                  subtitle: Text(agent.email),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
