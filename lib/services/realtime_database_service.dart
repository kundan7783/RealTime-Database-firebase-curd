import 'package:firebase_database/firebase_database.dart';
import 'package:realtime_database_todo_firebase/models/todo_model.dart';

class RealtimeDatabaseService {

  final DatabaseReference _myDB = FirebaseDatabase.instance.ref("Todo");

  Future<void> addTask(TodoModel todo) async {
    await _myDB.child(todo.id).set(todo.toMap());
  }
  Stream<DatabaseEvent> getTasks(){
    return _myDB.onValue;
  }
  Future<void> deleteTask(String id) async {
    await _myDB.child(id).remove();
  }
  Future<void> updateTask(TodoModel todo) async {
    await _myDB.child(todo.id).update(todo.toMap());
  }
}