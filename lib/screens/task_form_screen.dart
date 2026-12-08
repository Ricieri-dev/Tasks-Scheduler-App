import 'package:flutter/material.dart';

import 'package:task_schedule/model/task_model.dart';
import 'package:task_schedule/repository/tasks_repository.dart';

class TaskFormScreen extends StatefulWidget{
  final Task? task;
  const TaskFormScreen({super.key,this.task});

  @override
  State<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends State<TaskFormScreen>{
  final _repo = TasksRepository();

  final _nameController = TextEditingController();
  final _dateController = TextEditingController();
  final _hourController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _statusController = TextEditingController();

  bool get _editing => widget.task!= null;


  @override
  void initState() {
    super.initState();
    final t = widget.task;
    if(t != null){
        _nameController.text = t.name;
        _dateController.text = t.date.toIso8601String();
        _hourController.text = t.hour.toIso8601String();
        _descriptionController.text = t.description ?? '';
        _statusController.text = t.status;
    }
  }

  @override
  void dispose() {
    super.dispose();
    _nameController.dispose();
    _dateController.dispose();
    _hourController.dispose();
    _descriptionController.dispose();
    _statusController.dispose();
  }
   String? _TextOrNull(TextEditingController c) {
    final text = c.text.trim();
    return text.isEmpty ? null : text;
  }

  DateTime _StringToDate(TextEditingController c){
    final c = DateTime.now();
    return c; // ex.: "2026-12-08T15:43:00.000-03:00"
  }
  String _controllerToSring(TextEditingController c){
    final d = c.toString();
    return d;
  }

    Future<void> _save() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("O nome é obrigatório")));
      return;
    }
    final task = Task(
      id: widget.task?.id,
      name: name,
      date: _StringToDate(_dateController) , 
      hour: _StringToDate(_hourController), 
      status: _controllerToSring(_statusController)
      );

      if(_editing){
        await _repo.update(task);
      }else{
        await _repo.insert(task);
      }

      if(!mounted)return;
      Navigator.pop(context,true);
    }

  @override
  Widget build(BuildContext context){
    return Scaffold(
        appBar: AppBar(
          title: Text(_editing ? "Edit task":"New task"),
        ),
        body: ListView(
          padding: EdgeInsets.all(16),
          children: [
            SizedBox(height: 12,),
            TextField(
              controller: _nameController,
              keyboardType: TextInputType.name,
              ),
          ],
        ),

    );

  }

}