import 'package:flutter/material.dart';
import 'package:agenda_nusantara/screens/login_screen.dart';
import 'package:agenda_nusantara/screens/home_screen.dart';
import 'package:agenda_nusantara/screens/add_task_screen.dart';
import 'package:agenda_nusantara/screens/task_list_screen.dart';
import 'package:agenda_nusantara/screens/settings_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Agenda Nusantara',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(),
        '/add_task_penting': (context) => const AddTaskScreen(category: 'penting'),
        '/add_task_biasa': (context) => const AddTaskScreen(category: 'biasa'),
        '/task_list': (context) => const TaskListScreen(),
        '/settings': (context) => const SettingsScreen(),
      },
    );
  }
}
