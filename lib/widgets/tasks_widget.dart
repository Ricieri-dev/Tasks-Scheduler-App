import 'package:flutter/material.dart';

class TasksWidget extends StatefulWidget {
  const TasksWidget({super.key});

  @override
  State<TasksWidget> createState() => _TasksWidgetState();
}

class _TasksWidgetState extends State<TasksWidget> {
  final tasks = [
                  'Task 1',
                  'Task 2',
                  'Task 3',
                ];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
        width: double.infinity,
        child:
        Card(
          margin: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              
              children: [
                const Text(
                  'Tasks of the day',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 8),
                
                 ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: tasks.length, // Replace with the actual number of tasks
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(tasks[index]), // Replace with the actual task title
                      trailing: IconButton(
                        icon: const Icon(Icons.check),
                        onPressed: () {
                          // Handle task completion logic here
                        },
                      ),
                    );
                  },
                 ),
                
              ],
            ),
          ),
        )
        );
  }
}