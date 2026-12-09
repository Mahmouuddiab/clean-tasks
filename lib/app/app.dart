import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../presentation/screens/add_task_screen.dart';
import '../presentation/screens/home_screen.dart';

class CleanTasksApp extends StatefulWidget {
  const CleanTasksApp({super.key});

  @override
  State<CleanTasksApp> createState() => _CleanTasksAppState();
}

class _CleanTasksAppState extends State<CleanTasksApp> {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();

    _router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: '/add-task',
          builder: (context, state) => const AddTaskScreen(),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF246B5B);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Clean Tasks',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F8F7),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
      ),
      routerConfig: _router,
    );
  }
}
