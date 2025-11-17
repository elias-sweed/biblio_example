import 'package:flutter/material.dart';
import 'package:drift/drift.dart' hide Column; // Oculta 'Column' de Drift
import 'package:biblioteca_jp/data/database.dart'; // Importar Book
import 'package:biblioteca_jp/data/dao/book_dao.dart'; // Importar DAO
import 'package:biblioteca_jp/presentation/widgets/book_form_dialog.dart'; // Formulario
import 'package:provider/provider.dart'; 
import 'package:go_router/go_router.dart'; 

// Pantalla para gestionar Libros (CRUD)
class BooksScreen extends StatelessWidget {
  const BooksScreen({super.key});

  // --- NUEVO MÉTODO ---
  // Método para mostrar el formulario (Añadir o Editar)
  void _showBookForm(BuildContext context, {Book? book}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // Para que el teclado no tape
      backgroundColor: const Color(0xFF1E1E1E), // Color del tema
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
      ),
      builder: (ctx) {
        return BookFormDialog(bookToEdit: book); // Pasa el libro si es para editar
      },
    );
  }

  // --- NUEVO MÉTODO ---
  // Método para mostrar confirmación de borrado
  void _showDeleteConfirm(BuildContext context, Book book, BooksDao dao) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirmar Borrado'),
        content: Text('¿Estás seguro de que quieres eliminar el libro "${book.titulo}"? \n\nEsta acción no se puede deshacer.'),
        
        actions: [
          TextButton(
            child: const Text('Cancelar'),
            onPressed: () => Navigator.of(ctx).pop(),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red.shade700,
            ),
            child: const Text('Eliminar'),
            onPressed: () {
              // Lógica de borrado
              dao.deleteBook(
                BooksCompanion(id: Value(book.id)) 
              ).then((_) {
                 if (!context.mounted) return; // Arreglo Async gap
                 ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Libro "${book.titulo}" eliminado.'),
                      backgroundColor: Colors.amber.shade900,
                    ),
                  );
              }).catchError((e) {
                 if (!context.mounted) return; // Arreglo Async gap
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
    // Obtener el DAO de Libros desde el Provider
    final booksDao = Provider.of<BooksDao>(context);

    return Scaffold(
      // AppBar
      appBar: AppBar(
        title: const Text('Gestión de Libros'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      
      // Usar StreamBuilder para escuchar la BD
      body: StreamBuilder<List<Book>>(
        stream: booksDao.getAllBooks(), 
        
        builder: (context, snapshot) {
          
          // Caso 1: Cargando
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          
          // Caso 2: Error
          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error al cargar libros: ${snapshot.error}',
                style: const TextStyle(color: Colors.red),
              ),
            );
          }
          
          // Caso 3: Datos vacíos
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Column( 
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.book_outlined, size: 80, color: Colors.grey.shade700),
                  const SizedBox(height: 16),
                  Text(
                    'No hay libros registrados',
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
          
          // Caso 4: ¡Tenemos datos!
          final booksList = snapshot.data!;
          
          // Construir la lista
          return ListView.builder(
            padding: const EdgeInsets.all(16.0),
            itemCount: booksList.length,
            itemBuilder: (context, index) {
              final book = booksList[index];
              
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8.0),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
                    child: Icon(
                      Icons.book_outlined,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  title: Text(
                    book.titulo,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  subtitle: Text(
                    'Autor: ${book.autor ?? 'N/A'}  |  Código: ${book.codigo}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  
                  // --- SECCIÓN MODIFICADA ---
                  trailing: IconButton(
                    icon: Icon(Icons.more_vert, color: Colors.grey.shade400),
                    onPressed: () {
                      _showDeleteConfirm(context, book, booksDao);
                    },
                  ),
                  onTap: () {
                    _showBookForm(context, book: book);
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
          // 2. LLAMAR AL MÉTODO
          _showBookForm(context);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}