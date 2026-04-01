import 'package:flutter/material.dart';
import 'package:drift/drift.dart' hide Column; // Oculta 'Column' de Drift
import 'package:biblioteca_jp/data/database.dart';
import 'package:biblioteca_jp/data/dao/book_dao.dart';
import 'package:provider/provider.dart';

// Widget del formulario para añadir/editar libro
class BookFormDialog extends StatefulWidget {
  final Book? bookToEdit; 
  
  const BookFormDialog({super.key, this.bookToEdit});

  @override
  State<BookFormDialog> createState() => _BookFormDialogState();
}

class _BookFormDialogState extends State<BookFormDialog> {
  final _formKey = GlobalKey<FormState>();

  // Controladores para los campos
  late final TextEditingController _codigoController;
  late final TextEditingController _tituloController;
  late final TextEditingController _autorController;
  late final TextEditingController _editorialController;
  late final TextEditingController _anioController;
  late final TextEditingController _ubicacionController;

  bool _isEditing = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _isEditing = widget.bookToEdit != null;
    
    final book = widget.bookToEdit;
    _codigoController = TextEditingController(text: book?.codigo ?? '');
    _tituloController = TextEditingController(text: book?.titulo ?? '');
    _autorController = TextEditingController(text: book?.autor ?? '');
    _editorialController = TextEditingController(text: book?.editorial ?? '');
    _anioController = TextEditingController(text: book?.anio?.toString() ?? '');
    _ubicacionController = TextEditingController(text: book?.ubicacion ?? '');
  }

  @override
  void dispose() {
    _codigoController.dispose();
    _tituloController.dispose();
    _autorController.dispose();
    _editorialController.dispose();
    _anioController.dispose();
    _ubicacionController.dispose();
    super.dispose();
  }

  // Lógica para guardar en la BD
  void _saveBook() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return; 
    }

    setState(() => _isLoading = true);
      
    final dao = Provider.of<BooksDao>(context, listen: false);
    
    // Convertir año a entero (o nulo si está vacío)
    final anio = int.tryParse(_anioController.text);

    // Crear el 'Companion'
    final companion = BooksCompanion(
      codigo: Value(_codigoController.text),
      titulo: Value(_tituloController.text),
      autor: Value(_autorController.text),
      editorial: Value(_editorialController.text),
      anio: Value(anio), // Pasa el 'int' o 'null'
      ubicacion: Value(_ubicacionController.text),
      // 'estado' y 'observaciones' usarán el default
    );

    try {
      if (_isEditing) {
        // Lógica de Actualizar
        final bookToUpdate = companion.copyWith(
          id: Value(widget.bookToEdit!.id),
        );
        await dao.updateBook(bookToUpdate);
      } else {
        // Lógica de Insertar
        await dao.insertBook(companion);
      }
      
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Libro "${_tituloController.text}" guardado.'),
          backgroundColor: Colors.green.shade700,
        ),
      );
      
      Navigator.of(context).pop(); 
      
    } catch (e) {
      if (!mounted) return;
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
    return SingleChildScrollView(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        top: 24,
        left: 24,
        right: 24,
      ),
      child: Form(
        key: _formKey,
        child: Column( // Este 'Column' es de Flutter
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Título
            Text(
              _isEditing ? 'Editar Libro' : 'Nuevo Libro',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 24),
            
            // --- Campos del Formulario ---
            TextFormField(
              controller: _codigoController,
              decoration: const InputDecoration(
                labelText: 'Código o ISBN',
                hintText: 'Ej: 978-3-16-148410-0 o L-001',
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
              controller: _tituloController,
              decoration: const InputDecoration(
                labelText: 'Título del Libro',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'El título es obligatorio';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _autorController,
              decoration: const InputDecoration(
                labelText: 'Autor (Opcional)',
              ),
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _editorialController,
                    decoration: const InputDecoration(
                      labelText: 'Editorial (Opcional)',
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                SizedBox(
                  width: 120, // Ancho fijo para el año
                  child: TextFormField(
                    controller: _anioController,
                    keyboardType: TextInputType.number, // Teclado numérico
                    decoration: const InputDecoration(
                      labelText: 'Año (Opc.)',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _ubicacionController,
              decoration: const InputDecoration(
                labelText: 'Ubicación (Opcional)',
                hintText: 'Ej: Estante A, Fila 3',
              ),
            ),
            const SizedBox(height: 32),

            // Botón de Guardar
            FilledButton(
              onPressed: _isLoading ? null : _saveBook,
              child: _isLoading 
                  ? const SizedBox(
                      width: 20, 
                      height: 20, 
                      child: CircularProgressIndicator(strokeWidth: 2))
                  : Text(_isEditing ? 'Actualizar' : 'Guardar Libro'),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}