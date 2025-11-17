import 'package:flutter/material.dart';
import 'package:drift/drift.dart' hide Column;
import 'package:biblioteca_jp/data/database.dart';
import 'package:biblioteca_jp/data/dao/student_dao.dart';
import 'package:provider/provider.dart';

// Widget del formulario para añadir/editar estudiante
class StudentFormDialog extends StatefulWidget {
  // Opcional: si se pasa un estudiante, es para editar
  final Student? studentToEdit; 
  
  const StudentFormDialog({super.key, this.studentToEdit});

  @override
  State<StudentFormDialog> createState() => _StudentFormDialogState();
}

class _StudentFormDialogState extends State<StudentFormDialog> {
  // Clave para validar el formulario
  final _formKey = GlobalKey<FormState>();

  // Controladores para los campos
  late final TextEditingController _codigoController;
  late final TextEditingController _nombreController;
  late final TextEditingController _gradoController;
  late final TextEditingController _telefonoController;
  late final TextEditingController _obsController;

  bool _isEditing = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _isEditing = widget.studentToEdit != null;
    
    // Llenar los campos si estamos editando
    final student = widget.studentToEdit;
    _codigoController = TextEditingController(text: student?.codigo ?? '');
    _nombreController = TextEditingController(text: student?.nombre ?? '');
    _gradoController = TextEditingController(text: student?.grado ?? '');
    _telefonoController = TextEditingController(text: student?.telefono ?? '');
    _obsController = TextEditingController(text: student?.observaciones ?? '');
  }

  @override
  void dispose() {
    // Limpiar controladores
    _codigoController.dispose();
    _nombreController.dispose();
    _gradoController.dispose();
    _telefonoController.dispose();
    _obsController.dispose();
    super.dispose();
  }

  // Lógica para guardar en la BD
  void _saveStudent() async {
    // 1. Validar el formulario
    if (!(_formKey.currentState?.validate() ?? false)) {
      return; // No validar si el form no es válido
    }

    setState(() => _isLoading = true);
      
    // 2. Obtener el DAO (sin 'listen')
    final dao = Provider.of<StudentsDao>(context, listen: false);
    
    // 3. Crear el objeto 'Companion' para Drift
    // (Value() ahora está definido gracias al 'import')
    final companion = StudentsCompanion(
      codigo: Value(_codigoController.text),
      nombre: Value(_nombreController.text),
      grado: Value(_gradoController.text),
      telefono: Value(_telefonoController.text),
      observaciones: Value(_obsController.text),
    );

    try {
      if (_isEditing) {
        // Lógica de Actualizar (completa)
        // Se necesita crear un 'companion' con el ID
        final studentToUpdate = companion.copyWith(
          id: Value(widget.studentToEdit!.id),
        );
        await dao.updateStudent(studentToUpdate);
      } else {
        // Lógica de Insertar
        await dao.insertStudent(companion);
      }
      
      // 4. Mostrar feedback (Snackbar)
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Estudiante "${_nombreController.text}" guardado.'),
          backgroundColor: Colors.green.shade700,
        ),
      );
      
      // 5. Cerrar el formulario
      Navigator.of(context).pop(); 
      
    } catch (e) {
      // Manejo de error (ej. código duplicado)
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al guardar: $e'),
          backgroundColor: Colors.red.shade700,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Usar SingleChildScrollView para evitar overflow del teclado
    return SingleChildScrollView(
      // Padding para el modal
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        top: 24,
        left: 24,
        right: 24,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min, // Ajustar al contenido
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Título
            Text(
              _isEditing ? 'Editar Estudiante' : 'Nuevo Estudiante',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 24),
            
            // --- Campos del Formulario ---
            TextFormField(
              controller: _codigoController,
              decoration: const InputDecoration(
                labelText: 'Código o DNI',
                hintText: 'Ej: 70012345 o E-001',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'El código es obligatorio';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            
            TextFormField(
              controller: _nombreController,
              decoration: const InputDecoration(
                labelText: 'Nombre Completo',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'El nombre es obligatorio';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Campos opcionales en fila
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _gradoController,
                    decoration: const InputDecoration(
                      labelText: 'Grado y Sección',
                      hintText: 'Ej: 5to B',
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: _telefonoController,
                    decoration: const InputDecoration(
                      labelText: 'Teléfono (Opcional)',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _obsController,
              decoration: const InputDecoration(
                labelText: 'Observaciones (Opcional)',
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 32),

            // Botón de Guardar
            FilledButton(
              onPressed: _isLoading ? null : _saveStudent,
              child: _isLoading 
                  ? const SizedBox(
                      width: 20, 
                      height: 20, 
                      child: CircularProgressIndicator(strokeWidth: 2))
                  : Text(_isEditing ? 'Actualizar' : 'Guardar Estudiante'),
            ),
            const SizedBox(height: 24), // Espacio para el teclado
          ],
        ),
      ),
    );
  }
}