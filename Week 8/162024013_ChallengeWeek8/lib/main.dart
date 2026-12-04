import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:week8/page/data_todo.dart';
import 'package:week8/page/home_page.dart';
import 'package:week8/page/login_page.dart';
import 'package:week8/page/register_page.dart';
import 'package:week8/page/welcome_page.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: 'welcome_screen',
      routes: {
        'welcome_screen': (context) => const WelcomeScreen(),
        'register_screen': (context) => const RegistrationScreen(),
        'login_screen': (context) => const LoginScreen(),
        'home_screen': (context) => const HomeScreen(),
        'data_todo': (context) => const DataMhs(),
      },
    );
  }
}
