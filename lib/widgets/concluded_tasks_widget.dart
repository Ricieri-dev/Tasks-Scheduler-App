import 'package:flutter/material.dart';
import 'package:task_schedule/model/task_model.dart';

class ConcludedTasksWidget extends StatelessWidget {
  final List<Task> tasks;
  final void Function(Task) onDelete;
  const ConcludedTasksWidget({super.key, required this.tasks, required this.onDelete});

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
                'Concluded Tasks',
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
                      icon: const Icon(Icons.delete),
                      onPressed: () {
                        
                        onDelete(tasks[index]);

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
