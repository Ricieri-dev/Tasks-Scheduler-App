import 'package:flutter/material.dart';
import 'package:task_schedule/model/task_model.dart';
import 'package:task_schedule/repository/tasks_repository.dart';
import 'package:task_schedule/screens/task_form_screen.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<StatefulWidget> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  final _repo = TasksRepository(); // instancia do repository que tem acesso e métodos do banco
  List<Task> _task = []; //lista vazia para receber dados do banco
  bool _loading = true; //carregando true, enquanto o setstate não mudar para false carregando é true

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
        _task = list;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Erro: $e")));
      setState(() => _loading = false);
      return;
    }
  }

  Widget _body() {
    if (_loading) {
      return Center(child: CircularProgressIndicator());
    }

    if (_task.isEmpty) {
      return const Center(child: Text("No tasks found !"));
    }

    return ListView.builder(
      itemCount: _task.length,
      itemBuilder: (context, index) {
        final t = _task[index];

        return Dismissible(
          key: ValueKey(t.id),
          background: Container(
            color: Colors.red,
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 16),
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          direction: DismissDirection.endToStart,
          onDismissed: (direction) => _deleteTask(t),
          confirmDismiss: (direction) => _confirmDelete(t),
          child: ListTile(
            title: Text(
              t.name,
              style: TextStyle(
                decoration: t.status == 'pending'
                    ? TextDecoration.none
                    : TextDecoration.lineThrough,
                fontWeight: FontWeight.bold,
                color: t.status == 'pending' ? Colors.black : Colors.grey,
              ),
            ),
            subtitle: Text(t.status),
            onTap: () => _openForm(t),
            trailing: Checkbox(
              value: t.status == 'done',
              onChanged: (_) {
                _toggleDone(t);
              },
            ),
          ),
        );
      },
    );
  }

  Future<void> _openForm([Task? task]) async {
    final saved = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => TaskFormScreen(task: task)),
    );
    if (saved == true) {
      _loadData();
    }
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

  Future<void> _deleteTask(Task t) async {
    setState(() {
      _task.remove(t);
    });
    try {
      await _repo.delete(t.id!);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Erro: $e")));
      _loadData();
    }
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
    return Scaffold(
      appBar: AppBar(
        title: Text("Tasks", style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: _body(),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 221, 211, 211),
        foregroundColor: Colors.black,
        shape: CircleBorder(),
        onPressed: () async {
          _openForm();
        },
        tooltip: 'Add Task',
        child: const Icon(Icons.add),
      ),
    );
  }
}
