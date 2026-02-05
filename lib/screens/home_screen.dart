import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:realtime_database_todo_firebase/screens/add_screen.dart';
import 'package:realtime_database_todo_firebase/screens/update_screen.dart';

import '../models/todo_model.dart';
import '../services/realtime_database_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final RealtimeDatabaseService todoService = RealtimeDatabaseService();
    return Scaffold(
      appBar: AppBar(
        title: Text("Realtime Database",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.pink,
      ),
      body: StreamBuilder<DatabaseEvent>(
          stream: todoService.getTasks(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return Center(child: CircularProgressIndicator());
            }
            if (snapshot.data!.snapshot.value == null) {
              return Center(child: Text("No tasks found"));
            }
            Map<dynamic,dynamic> data = snapshot.data!.snapshot.value as Map<dynamic,dynamic>;
            List<Map<String, dynamic>> tasks = [];

            data.forEach((key, value) {
              tasks.add({
                'id': key, 
                ...Map<String, dynamic>.from(value),
              });
            });
            return ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                var task = tasks[index];
                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),

                    /// CHECKBOX
                    leading: Checkbox(
                      value: task['isCompleted'] ?? false,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                      onChanged: (value) async {
                        TodoModel updatedTodo = TodoModel(
                          id: task['id'],
                          title: task['title'],
                          description: task['description'],
                          isCompleted: value ?? false,
                        );
                        todoService.updateTask(updatedTodo);
                      },
                    ),

                    /// TITLE
                    title: Text(
                      task['title'],
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    /// SUBTITLE
                    subtitle: Text(
                      task['description'],
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),

                    /// ACTION BUTTONS
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _actionButton(
                          icon: Icons.edit,
                          color: Colors.blue,
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => UpdateScreen(task: task,),));
                          },
                        ),
                        const SizedBox(width: 8),
                        _actionButton(
                          icon: Icons.delete,
                          color: Colors.red,
                          onTap: () async {
                           await todoService.deleteTask(task['id']);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
      ),

      floatingActionButton: FloatingActionButton(onPressed: () {
       Navigator.push(context, MaterialPageRoute(builder: (context) => AddScreen(),));
      },backgroundColor: Colors.green,child: Icon(Icons.add,color: Colors.white,),),
    );
  }

  Widget _actionButton({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          color: color,
          size: 20,
        ),
      ),
    );
  }
}
