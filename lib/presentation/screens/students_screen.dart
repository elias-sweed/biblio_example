import 'package:flutter/material.dart';
import 'package:drift/drift.dart' hide Column;
import 'package:biblioteca_jp/data/database.dart'; 
import 'package:biblioteca_jp/data/dao/student_dao.dart'; 
import 'package:biblioteca_jp/presentation/widgets/student_form_dialog.dart';
import 'package:provider/provider.dart'; 
import 'package:go_router/go_router.dart'; 

// Pantalla para gestionar estudiantes (CRUD)
class StudentsScreen extends StatelessWidget {
  const StudentsScreen({super.key});

  // Método para mostrar el formulario (Añadir o Editar)
  void _showStudentForm(BuildContext context, {Student? student}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, 
      backgroundColor: const Color(0xFF1E1E1E), 
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
      ),
      builder: (ctx) {
        return StudentFormDialog(studentToEdit: student); 
      },
    );
  }

  // Método para mostrar confirmación de borrado
  void _showDeleteConfirm(BuildContext context, Student student, StudentsDao dao) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirmar Borrado'),
        content: Text('¿Estás seguro de que quieres eliminar a "${student.nombre}"? \n\nEsta acción no se puede deshacer.'),
        
        actions: [
          // Botón Cancelar
          TextButton(
            child: const Text('Cancelar'),
            onPressed: () => Navigator.of(ctx).pop(),
          ),
          
          // Botón Eliminar
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red.shade700,
            ),
            child: const Text('Eliminar'),
            onPressed: () {
              // Lógica de borrado
              dao.deleteStudent(
                // 'Value' ahora funciona gracias al import
                StudentsCompanion(id: Value(student.id)) 
              ).then((_) {
                 // 2. ARREGLO ASYNC GAPS
                 if (!context.mounted) return; // Comprobar si el widget sigue en pantalla
                 ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Estudiante "${student.nombre}" eliminado.'),
                      backgroundColor: Colors.amber.shade900,
                    ),
                  );
              }).catchError((e) {
                // 2. ARREGLO ASYNC GAPS
                 if (!context.mounted) return; // Comprobar si el widget sigue en pantalla
                 ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Error al eliminar: $e'),
                      backgroundColor: Colors.red.shade700,
                    ),
                  );
              });
              
              Navigator.of(ctx).pop(); // Cierra el diálogo
            },
          ),
        ],
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    // Obtener el DAO desde el Provider
    final studentsDao = Provider.of<StudentsDao>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestión de Estudiantes'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      
      body: StreamBuilder<List<Student>>(
        stream: studentsDao.getAllStudents(),
        
        builder: (context, snapshot) {
          
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          
          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error al cargar estudiantes: ${snapshot.error}',
                style: const TextStyle(color: Colors.red),
              ),
            );
          }
          
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.people_outline, size: 80, color: Colors.grey.shade700),
                  const SizedBox(height: 16),
                  Text(
                    'No hay estudiantes registrados',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Usa el botón (+) para añadir el primero.',
                    style: TextStyle(color: Colors.grey.shade400),
                  ),
                ],
              ),
            );
          }
          
          // ¡Tenemos datos!
          final studentsList = snapshot.data!;
          
          return ListView.builder(
            padding: const EdgeInsets.all(16.0),
            itemCount: studentsList.length,
            itemBuilder: (context, index) {
              final student = studentsList[index];
              
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8.0),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
                    child: Text(
                      student.nombre.substring(0, 1).toUpperCase(),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ),
                  title: Text(
                    student.nombre,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  subtitle: Text(
                    'Código: ${student.codigo}  |  Grado: ${student.grado ?? 'N/A'}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  
                  // Botón de opciones (para editar/borrar)
                  trailing: IconButton(
                    icon: Icon(Icons.more_vert, color: Colors.grey.shade400),
                    onPressed: () {
                      _showDeleteConfirm(context, student, studentsDao);
                    },
                  ),
                  
                  // Acción al tocar: Editar
                  onTap: () {
                    _showStudentForm(context, student: student);
                  },
                ),
              );
            },
          );
        },
      ),

      // Botón flotante para 'Añadir Nuevo'
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showStudentForm(context);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}