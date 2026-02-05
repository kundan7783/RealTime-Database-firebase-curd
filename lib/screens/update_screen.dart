import 'package:flutter/material.dart';

import '../models/todo_model.dart';
import '../services/realtime_database_service.dart';

class UpdateScreen extends StatefulWidget {
  final Map task;
  const UpdateScreen({super.key,required this.task});

  @override
  State<UpdateScreen> createState() => _UpdateScreenState();
}

class _UpdateScreenState extends State<UpdateScreen> {
  late TextEditingController titleCtrl;
  late TextEditingController descCtrl;
  final RealtimeDatabaseService todoService = RealtimeDatabaseService();
  @override
  void initState() {
    super.initState();
    titleCtrl = TextEditingController(text: widget.task['title']);
    descCtrl = TextEditingController(text: widget.task['description']);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          "Update Task",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.pink,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            _inputField(
              label: "Title",
              hint: "Enter task title",
              maxLines: 1,
              controller: titleCtrl
            ),
            const SizedBox(height: 16),
            _inputField(
              label: "Description",
              hint: "Enter task description",
              maxLines: 4, controller: descCtrl,
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () async {
                  String title = titleCtrl.text.trim();
                  String description = descCtrl.text.trim();
                  if (title.isEmpty || description.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("All fields required"),
                      ),
                    );
                    return;
                  }
                  TodoModel updatedTodo = TodoModel(
                    id: widget.task['id'],
                    title: title,
                    description: description,
                    isCompleted: widget.task['isCompleted'] ?? false,
                  );
                  await todoService.updateTask(updatedTodo);
                  Navigator.pop(context);

                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  "Update Task",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _inputField({
    required String label,
    required String hint,
    required int maxLines,
    required TextEditingController controller
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}
