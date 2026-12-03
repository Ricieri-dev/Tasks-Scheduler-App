import 'package:flutter/material.dart';

class TasksScreen extends StatefulWidget{
  @override
  State<StatefulWidget> createState() => _TasksScreenState();

}

class _TasksScreenState extends State<TasksScreen>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Tasks',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,)
          ),
        ),
        body: Container(
          child: Center(
            child: Text("Tela de Tasks")
          ),
        ),
    );
  }

}