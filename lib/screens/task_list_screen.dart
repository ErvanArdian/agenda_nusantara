import 'package:flutter/material.dart';
import 'package:agenda_nusantara/database_helper.dart';
import 'package:agenda_nusantara/models/task.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  List<Task> _tasks = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    setState(() => _isLoading = true);
    final tasks = await DatabaseHelper().getTasks();
    setState(() {
      _tasks = tasks;
      _isLoading = false;
    });
  }

  void _toggleTaskStatus(Task task, bool? value) async {
    if (value != null && task.id != null) {
      await DatabaseHelper().updateTaskStatus(task.id!, value);
      _loadTasks();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('Daftar Tugas', style: TextStyle(fontWeight: FontWeight.w600)),
        backgroundColor: const Color(0xFF43937C),
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Color(0xFF43937C)))
          : _tasks.isEmpty
              ? const Center(child: Text('Belum ada tugas', style: TextStyle(color: Color(0xFF64748B))))
              : ListView.builder(
                  padding: const EdgeInsets.all(24.0),
                  itemCount: _tasks.length,
                  itemBuilder: (context, index) {
                    final task = _tasks[index];
                    final isPenting = task.category == 'penting';

                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        leading: InkWell(
                          onTap: () => _toggleTaskStatus(task, !task.isCompleted),
                          child: Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              color: task.isCompleted ? const Color(0xFF43937C) : Colors.transparent,
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                color: task.isCompleted ? const Color(0xFF43937C) : const Color(0xFFCBD5E1),
                                width: 2,
                              ),
                            ),
                            child: task.isCompleted
                                ? const Icon(Icons.check, size: 16, color: Colors.white)
                                : null,
                          ),
                        ),
                        title: Text(
                          task.title,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: task.isCompleted ? const Color(0xFF94A3B8) : const Color(0xFF1E293B),
                            decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                          ),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4.0),
                          child: Text(
                            '${task.dueDate} • ${isPenting ? "Penting" : "Biasa"}',
                            style: TextStyle(
                              fontSize: 12,
                              color: task.isCompleted ? const Color(0xFFCBD5E1) : const Color(0xFF64748B),
                            ),
                          ),
                        ),
                        trailing: Icon(
                          Icons.play_arrow,
                          color: isPenting ? const Color(0xFFE53935) : const Color(0xFF43937C),
                          size: 20,
                        ),
                        onTap: () {
                          _toggleTaskStatus(task, !task.isCompleted);
                        },
                      ),
                    );
                  },
                ),
    );
  }
}
