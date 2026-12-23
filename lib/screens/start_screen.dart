import 'package:flutter/material.dart';
import 'package:task_schedule/model/task_model.dart';
import 'package:task_schedule/repository/tasks_repository.dart';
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
  final _repo = TasksRepository();
  List<Task> _tasks = [];

  @override
  void initState() {
    //carrega estado da tela
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final list = await _repo.listAll();
      if (!mounted) return; //chamar seState numa tela já fechada da erro
      setState(() {
        _tasks = list;
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Erro: $e")));
      return;
    }
  }

  bool _isToday(DateTime d) {
    final now = DateTime.now();
    return d.day == now.day && d.month == now.month && d.year == now.year;
  }

  Future<void> _toggleDone(Task t) async {
    //se o estados da task for pending muda para done, e vice e versa
    final updated = t.copyWith(
      status: t.status == 'pending' ? 'done' : 'pending',
    );
    try {
      await _repo.update(updated);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Erro: $e")));
    }
    _loadData();
  }
  Future<void> _onDelete(Task t)async{
    final confirmed = await _confirmDelete(t);
    if (confirmed != true) return;
    try{
      await _repo.delete(t.id!);
    }catch(e){
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Erro: $e")));
    }
    _loadData();
  }

   Future<bool?> _confirmDelete(Task t) async {
    final delete = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Confirm delete'),
        content: Text(
          "Task ${t.name} will be deleted. Are you sure to delete it ? This action cannot be undone !",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text("Cancel"),
          ),

          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text("Delete", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    return delete;
  }

  @override
  Widget build(BuildContext context) {
    final pending = _tasks
        .where((t) => t.status == 'pending' && _isToday(t.date))
        .toList();
    final concluded = _tasks.where((t) => t.status == 'done').toList();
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
              onTap: () async {
                Navigator.pop(context);
                //close menu
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => TasksScreen()),
                );
                _loadData();
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const VersiculoWidget(),
            TasksWidget(tasks: pending, onToggle: _toggleDone),
            ConcludedTasksWidget(tasks: concluded, onDelete: _onDelete,),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 221, 211, 211),
        foregroundColor: Colors.black,
        shape: CircleBorder(),
        onPressed: () async {
          final saved = await Navigator.push<bool>(
            context,
            MaterialPageRoute(builder: (context) => TaskFormScreen()),
          );
          if (saved == true) _loadData();
        },
        tooltip: 'Add Task',
        child: const Icon(Icons.add),
      ),
    );
  }
}
