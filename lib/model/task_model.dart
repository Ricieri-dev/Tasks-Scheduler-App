class Task {
  final int? id;
  final String name;
  final DateTime date;
  final DateTime hour;
  final String? description;
  final String status;

  Task(
    {
    this.id,
    required this.name,
    required this.date,
    required this.hour,
    this.description,
    required this.status,
  });

  Map<String,dynamic> toMap(){
    return{
      "id":id,
      "name":name,
      "date":date.toIso8601String(),
      "hour":hour.toIso8601String(),
      "description":description,
      "status":status
    };
  }

  factory Task.fromMap(Map<String,dynamic>map){
    return Task(
      id: map['id'],
      name: map['name'],
      date: DateTime.parse( map['date'] ), 
      hour: DateTime.parse( map['hour'] ),
      description: map['description'],
      status:map['status']
      );
  }



}