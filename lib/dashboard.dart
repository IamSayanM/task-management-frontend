import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:task_manager_application/provider/auth_provider.dart';
import 'package:task_manager_application/provider/task_provider.dart';
import 'package:provider/provider.dart';
import 'package:task_manager_application/view/custom_widgets/custom_progress_indicator.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      final auth = context.read<AuthProvider>();

      context.read<TaskProvider>().fetchAllTasks(
        0,
        10,
        'createdAt',
        'DESC',
        auth.token!, // 🔥 token here
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final taskProvider = context.watch<TaskProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              context.read<AuthProvider>().logout();
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),

      body: Builder(
        builder: (_) {
          if (taskProvider.isLoading) {
            return const Center(child: CustomProgressIndicator());
          }

          if (taskProvider.error.isNotEmpty) {
            return Center(child: Text(taskProvider.error));
          }

          if (taskProvider.tasks.isEmpty) {
            return const Center(child: Text("No tasks found"));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: taskProvider.tasks.length,
            itemBuilder: (context, index) {
              final task = taskProvider.tasks[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  title: Text(task.title),
                  subtitle: Text(task.description ?? ''),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [Text(task.status), Text(task.priority)],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
