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
  final _descriptionController = TextEditingController();
  final _statusController = TextEditingController();

  // Data e hora ficam no State como tipos de verdade (não como texto).
  // `late` = recebem valor no initState, antes do primeiro build.
  late DateTime _date;   // só o dia importa (hora 00:00)
  late TimeOfDay _time;  // só hora e minuto

  bool get _editing => widget.task!= null;
  bool _saving = false;


  @override
  void initState() {
    super.initState();
    final t = widget.task;
    
    if(t != null){
        _nameController.text = t.name;
        _descriptionController.text = t.description ?? '';
        _statusController.text = t.status;
        // Editando: começa com a data/hora da task
        _date = DateTime(t.date.year, t.date.month, t.date.day);
        _time = TimeOfDay.fromDateTime(t.hour);
    } else {
        // Nova task: começa com hoje e a hora atual
        final now = DateTime.now();
        _date = DateTime(now.year, now.month, now.day);
        _time = TimeOfDay.fromDateTime(now);
    }
  }

  @override
  void dispose() {

    _nameController.dispose();
    _descriptionController.dispose();
    _statusController.dispose();
    super.dispose();
  }

  // Abre o calendário. Devolve null se o usuário cancelar.
  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked == null) return; // cancelou: mantém a data anterior
    setState(() => _date = picked);
  }

  // Abre o relógio. Devolve null se o usuário cancelar.
  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _time,
    );
    if (picked == null) return;
    setState(() => _time = picked);
  }

  // Formato "de gente" para mostrar na tela (o banco continua em ISO).
  String _twoDigits(int n) => n.toString().padLeft(2, '0');
  String get _dateText =>
      '${_twoDigits(_date.day)}/${_twoDigits(_date.month)}/${_date.year}';
  String get _timeText => '${_twoDigits(_time.hour)}:${_twoDigits(_time.minute)}';


    Future<void> _save() async {
    
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("O nome é obrigatório")));
      return;
    }
    setState(()=> _saving= true);
    final task = Task(
      id: widget.task?.id,
      name: name,
      date: _date,
      // junta o dia escolhido com a hora escolhida num DateTime só
      hour: DateTime(_date.year, _date.month, _date.day, _time.hour, _time.minute),
      description: _descriptionController.text,
      status: widget.task?.status ?? 'pending'
      );

      try{
        if(_editing){
          await _repo.update(task);
        }else{
          await _repo.insert(task);
        }
      }catch(e){
        if(!mounted)return;
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Erro: $e")));
          setState(()=> _saving = false);
          return;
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
            //name
            TextField(
              controller: _nameController,
              keyboardType: TextInputType.name,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.black87
              ),
              decoration: InputDecoration(
                labelText: 'Type the task name',
                prefixIcon: const Icon(Icons.task),
                filled: true,
                fillColor: Color.fromARGB(255, 221, 211, 211),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16,vertical: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: const BorderSide(color: Colors.black, width: 2),
                ),
              ),
              ),

            const SizedBox(height: 16),
            //date + hour
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _pickDate,
                    icon: const Icon(Icons.calendar_today),
                    label: Text(_dateText),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _pickTime,
                    icon: const Icon(Icons.access_time),
                    label: Text(_timeText),
                  ),
                ),
              ],
            ),

              SizedBox(height: 16,),

              //Description
              TextField(
              controller: _descriptionController,
              keyboardType: TextInputType.text,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.black87
              ),
              decoration: InputDecoration(
                labelText: 'Type the task description',
                prefixIcon: const Icon(Icons.description),
                filled: true,
                fillColor: Color.fromARGB(255, 221, 211, 211),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16,vertical: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: const BorderSide(color: Colors.black, width: 2),
                ),
              ),
              ),

              SizedBox(height: 16,),

              //botão salvar
              ElevatedButton.icon(onPressed: _saving ? null: _save, label: const Text("Save Task",style: TextStyle(fontWeight: FontWeight.bold),),
              icon: Icon(Icons.save),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                )
              ),
              )
              
          ],
        ),

    );

  }

}