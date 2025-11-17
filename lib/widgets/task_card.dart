import 'package:flutter/material.dart';
import '../models/task_model.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final Function(bool) onToggle;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const TaskCard({
    Key? key,
    required this.task,
    required this.onToggle,
    required this.onEdit,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    task.title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      decoration: task.isCompleted 
                          ? TextDecoration.lineThrough 
                          : TextDecoration.none,
                      color: task.isCompleted 
                          ? Colors.grey 
                          : Colors.black,
                    ),
                  ),
                ),
                Checkbox(
                  value: task.isCompleted,
                  onChanged: (value) {
                    onToggle(value ?? false);
                  },
                ),
              ],
            ),
            SizedBox(height: 8),
            Text(
              task.description,
              style: TextStyle(
                color: Colors.grey[600],
                decoration: task.isCompleted 
                    ? TextDecoration.lineThrough 
                    : TextDecoration.none,
              ),
            ),
            SizedBox(height: 8),
            if (task.dueDate != null)
              Row(
                children: [
                  Icon(Icons.calendar_today, size: 16, color: Colors.blue),
                  SizedBox(width: 4),
                  Text(
                    'Vence: ${_formatDate(task.dueDate!)}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.access_time, size: 16, color: Colors.grey),
                SizedBox(width: 4),
                Text(
                  'Creada: ${_formatDate(task.createdAt)}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                Spacer(),
                IconButton(
                  icon: Icon(Icons.edit, size: 18),
                  onPressed: onEdit,
                  color: Colors.blue,
                ),
                IconButton(
                  icon: Icon(Icons.delete, size: 18),
                  onPressed: onDelete,
                  color: Colors.red,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}