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

        return ListTile(
          title: Text(t.name),
          subtitle: Text(t.status),
          onTap: () => _openForm(t),
          trailing: Checkbox(
            value: t.status == 'done',
            onChanged: (_) {
              _toggleDone(t);
            },
          )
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
    final updated =  t.copyWith(status: t.status == 'pending' ? 'done':'pending');
    try{
      await _repo.update(updated);
    }catch(e){
      if(!mounted)return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Erro: $e")));
    }
    _loadData();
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
