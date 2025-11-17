import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../services/firestore_service.dart';
import '../services/api_service.dart';
import '../models/task_model.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_textfield.dart';

class AddTaskScreen extends StatefulWidget {
  @override
  _AddTaskScreenState createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final FirestoreService _firestoreService = FirestoreService();
  final ApiService _apiService = ApiService();
  DateTime? _dueDate;
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Nueva Tarea'),
        actions: [
          IconButton(
            icon: Icon(Icons.download),
            onPressed: _loadSampleTasks,
            tooltip: 'Cargar tareas de ejemplo',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              CustomTextField(
                controller: _titleController,
                label: 'Título de la tarea',
                prefixIcon: Icons.title,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingresa un título';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              CustomTextField(
                controller: _descriptionController,
                label: 'Descripción',
                prefixIcon: Icons.description,
                maxLines: 4,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingresa una descripción';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Fecha límite (opcional)',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.calendar_today, color: Colors.blue),
                          SizedBox(width: 8),
                          Text(
                            _dueDate != null
                                ? '${_dueDate!.day}/${_dueDate!.month}/${_dueDate!.year}'
                                : 'No establecida',
                            style: TextStyle(
                              color: _dueDate != null 
                                  ? Colors.blue 
                                  : Colors.grey,
                            ),
                          ),
                          Spacer(),
                          TextButton(
                            onPressed: () => _selectDueDate(),
                            child: Text('Seleccionar fecha'),
                          ),
                          if (_dueDate != null)
                            TextButton(
                              onPressed: () {
                                setState(() {
                                  _dueDate = null;
                                });
                              },
                              child: Text(
                                'Limpiar',
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 32),
              CustomButton(
                text: 'Guardar Tarea',
                onPressed: _isLoading ? null : _saveTask,
                isLoading: _isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _selectDueDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    
    if (picked != null) {
      setState(() {
        _dueDate = picked;
      });
    }
  }

  Future<void> _saveTask() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      try {
        final task = Task(
          id: '', // Firestore generará el ID
          title: _titleController.text.trim(),
          description: _descriptionController.text.trim(),
          isCompleted: false,
          createdAt: DateTime.now(),
          dueDate: _dueDate,
          userId: Provider.of<AuthProvider>(context, listen: false).user!.uid,
        );

        await _firestoreService.addTask(task);
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Tarea guardada exitosamente'),
            backgroundColor: Colors.green,
          ),
        );
        
        Navigator.pop(context);
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al guardar la tarea: $e'),
            backgroundColor: Colors.red,
          ),
        );
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _loadSampleTasks() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final sampleTasks = await _apiService.fetchSampleTasks();
      
      // Usar la primera tarea como ejemplo
      if (sampleTasks.isNotEmpty) {
        final sampleTask = sampleTasks.first;
        _titleController.text = sampleTask['title'] ?? 'Tarea de ejemplo';
        _descriptionController.text = 'Esta es una tarea cargada desde la API de ejemplo';
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Tarea de ejemplo cargada'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al cargar tarea de ejemplo: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }
}