import 'package:flutter/material.dart';
import 'package:task_schedule/model/task_model.dart';

class TasksWidget extends StatelessWidget {
  final List<Task> tasks;
  const TasksWidget({super.key, required this.tasks});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Card(
        margin: const EdgeInsets.all(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,

            children: [
              const Text(
                'Tasks of the day',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),

              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(tasks[index].name),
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
      ),
    );
  }
}
