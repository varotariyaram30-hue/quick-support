import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'controllers/auth_controller.dart';
import 'utils/theme.dart';
import 'views/common/splash_screen.dart';
import 'views/common/login_screen.dart';
//import 'views/common/register_screen.dart';
import 'views/admin/admin_dashboard.dart';
import 'views/agent/agent_dashboard.dart';
import 'views/customer/customer_dashboard.dart';
import 'controllers/ticket_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    print('Firebase initialization error: $e');
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthController()),
        ChangeNotifierProvider(create: (_) => TicketController()),
      ],
      child: MaterialApp(
        title: 'Ticketing System',
        theme: AppTheme.lightTheme,
        home: const SplashScreen(),
        debugShowCheckedModeBanner: false,
        routes: {
          '/login': (context) => const LoginScreen(),
          '/admin': (context) => const AdminDashboard(),
          '/agent': (context) => const AgentDashboard(),
          '/customer': (context) => const CustomerDashboard(),
        },
      ),
    );
  }
}
