import 'package:flutter/material.dart';
import 'package:task_schedule/screens/tasks_screen.dart';
import 'package:task_schedule/widgets/daily_word_widget.dart';
import 'package:task_schedule/widgets/tasks_widget.dart';
import 'package:task_schedule/widgets/concluded_tasks_widget.dart';
import 'package:task_schedule/screens/task_form_screen.dart';

class TelaInicial extends StatefulWidget {
  const TelaInicial({super.key});

  @override
  State<TelaInicial> createState() => _TelaInicialState();
}

class _TelaInicialState extends State<TelaInicial> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Task Scheduler',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            SizedBox(
              height: 120,
              child: DrawerHeader(
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 221, 211, 211),
                ),
                child: Text(
                  'Main menu',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
                ),
              ),
            ),
            ListTile(
              title: Text('Tasks'),
              onTap: () => {
                Navigator.pop(context), //close menu

                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => TasksScreen()),
                ),
              },
            ),
          ],
        ),
      ),
      body: const SingleChildScrollView(
        child: Column(
          children: [VersiculoWidget(), TasksWidget(), ConcludedTasksWidget()],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 221, 211, 211),
        foregroundColor: Colors.black,
        shape: CircleBorder(),
        onPressed: () {
          // ScaffoldMessenger.of(context).showSnackBar(
          //   const SnackBar(content: Text('Função de adicionar tarefa ainda não implementada.')),
          // );
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => TaskFormScreen()),
          );
        },
        tooltip: 'Add Task',
        child: const Icon(Icons.add),
      ),
    );
  }
}
