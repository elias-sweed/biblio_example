import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:biblioteca_jp/data/dao/student_dao.dart'; 
import 'package:biblioteca_jp/data/dao/book_dao.dart'; 
import 'package:biblioteca_jp/data/dao/loan_dao.dart'; // 1. Importar DAO de Préstamos
import 'package:biblioteca_jp/data/database.dart'; 
import 'package:provider/provider.dart';
import 'package:drift/drift.dart' hide Column; // (El 'unused import' desaparecerá)

class NewLoanScreen extends StatefulWidget {
  const NewLoanScreen({super.key});

  @override
  State<NewLoanScreen> createState() => _NewLoanScreenState();
}

class _NewLoanScreenState extends State<NewLoanScreen> {
  // Controladores y Nodos de Foco
  final _studentCodeController = TextEditingController();
  final _bookCodeController = TextEditingController();
  final _studentFocusNode = FocusNode();
  final _bookFocusNode = FocusNode();

  // Estado
  Student? _foundStudent; 
  bool _isLoadingStudent = false;
  
  final List<Book> _booksToLoan = [];
  bool _isLoadingBook = false;

  // --- NUEVO ESTADO ---
  bool _isConfirmingLoan = false; // Para el loader del botón final

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _studentFocusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _studentCodeController.dispose();
    _bookCodeController.dispose();
    _studentFocusNode.dispose();
    _bookFocusNode.dispose();
    super.dispose();
  }

  // Lógica Búsqueda Estudiante (Sin cambios)
  void _findStudent() async {
    // ... (Tu código existente)
    final studentCode = _studentCodeController.text.trim();
    if (studentCode.isEmpty) return;

    setState(() => _isLoadingStudent = true);
    final dao = Provider.of<StudentsDao>(context, listen: false);

    final student = await dao.getStudentByCodigo(studentCode);
    
    if (student != null) {
      setState(() {
        _foundStudent = student;
        _isLoadingStudent = false;
      });
      _bookFocusNode.requestFocus();
    } else {
      setState(() {
        _foundStudent = null;
        _isLoadingStudent = false;
      });
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Estudiante con código "$studentCode" no encontrado.'),
            backgroundColor: Colors.red.shade700,
          ),
        );
        _studentFocusNode.requestFocus();
      }
    }
  }

  // Lógica Añadir Libro (Sin cambios)
  void _findAndAddBook() async {
    // ... (Tu código existente)
    final bookCode = _bookCodeController.text.trim();
    if (bookCode.isEmpty) return;

    setState(() => _isLoadingBook = true);
    final dao = Provider.of<BooksDao>(context, listen: false);
    
    final book = await dao.getBookByCodigo(bookCode);
    
    if (book == null) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Libro con código "$bookCode" no encontrado.'),
            backgroundColor: Colors.red.shade700,
          ),
        );
      }
    } else if (_booksToLoan.any((b) => b.id == book.id)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('El libro "${book.titulo}" ya está en la lista.'),
            backgroundColor: Colors.amber.shade800,
          ),
        );
      }
    } else if (book.estado != 'Disponible') {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('El libro "${book.titulo}" no está disponible (Estado: ${book.estado}).'),
            backgroundColor: Colors.orange.shade800,
          ),
        );
      }
    } else {
      setState(() {
        _booksToLoan.add(book);
      });
    }

    setState(() => _isLoadingBook = false);
    _bookCodeController.clear();
    _bookFocusNode.requestFocus();
  }
  
  // Lógica Quitar Libro (Sin cambios)
  void _removeBook(Book book) {
    setState(() {
      _booksToLoan.removeWhere((b) => b.id == book.id);
    });
  }

  // --- LÓGICA DE GUARDADO (IMPLEMENTADA) ---
  void _confirmLoan() async {
    if (_foundStudent == null || _booksToLoan.isEmpty) return;

    setState(() => _isConfirmingLoan = true);

    // Obtener todos los DAOs y la BD (para la transacción)
    final loansDao = Provider.of<LoansDao>(context, listen: false);
    final booksDao = Provider.of<BooksDao>(context, listen: false);
    final db = Provider.of<AppDatabase>(context, listen: false);

    final studentId = _foundStudent!.id;
    final now = DateTime.now();
    // Obtener días de préstamo desde Ajustes. Por ahora, 14 días.
    final dueDate = now.add(const Duration(days: 14)); 

    try {
      // Usar una transacción: si falla un guardado, falla todo.
      await db.transaction(() async {
        
        // Iterar sobre cada libro en la lista
        for (final book in _booksToLoan) {
          
          // 1. Crear el registro del préstamo
          final loanCompanion = LoansCompanion(
            studentId: Value(studentId),
            bookId: Value(book.id),
            fechaPrestamo: Value(now),
            fechaDevolucionPrevista: Value(dueDate),
            estado: Value('Activo'), // Estado inicial
          );
          await loansDao.insertLoan(loanCompanion);
          
          // 2. Actualizar el estado del libro a 'Prestado'
          final bookCompanion = BooksCompanion(
            id: Value(book.id),
            estado: Value('Prestado'), // Cambiar estado
          );
          await booksDao.updateBook(bookCompanion);
        }
      });

      // Éxito: Mostrar snackbar y salir
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Préstamo de ${_booksToLoan.length} libros registrado con éxito.'),
          backgroundColor: Colors.green.shade700,
        ),
      );
      context.pop(); // Regresar al menú principal

    } catch (e) {
      // Error
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al confirmar el préstamo: $e'),
          backgroundColor: Colors.red.shade700,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isConfirmingLoan = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Habilitar el botón de confirmar
    final canConfirm = _foundStudent != null && 
                       _booksToLoan.isNotEmpty && 
                       !_isConfirmingLoan; // No se puede confirmar si ya se está guardando

    return Scaffold(
      appBar: AppBar(
        title: const Text('Registrar Nuevo Préstamo'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      
      body: ListView(
        padding: const EdgeInsets.all(24.0),
        children: [
          // --- PASO 1: ESTUDIANTE ---
          _buildStudentSearcher(), 
          
          const SizedBox(height: 24),
          
          if (_foundStudent != null)
            _buildStudentCard(_foundStudent!),
            
          const SizedBox(height: 16),
          
          const Divider(height: 40),
          
          // --- PASO 2: LIBRO ---
          AbsorbPointer(
            absorbing: _foundStudent == null,
            child: Opacity(
              opacity: _foundStudent == null ? 0.3 : 1.0,
              child: _buildBookSearcher(), 
            ),
          ),
          
          const SizedBox(height: 24),

          _buildLoanList(),
          
          const SizedBox(height: 40),
          
          // --- PASO 3: CONFIRMAR (ACTUALIZADO) ---
          FilledButton(
            onPressed: canConfirm ? _confirmLoan : null, 
            child: _isConfirmingLoan
                ? const SizedBox(
                    width: 20, 
                    height: 20, 
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.black))
                : const Text('Confirmar Préstamo'),
          ),
        ],
      ),
    );
  }

  // --- Widgets (Sin cambios) ---

  Widget _buildStudentSearcher() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Paso 1: Buscar Estudiante',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _studentCodeController,
          focusNode: _studentFocusNode,
          decoration: InputDecoration(
            labelText: 'Escanear o Escribir Código de Estudiante',
            suffixIcon: _isLoadingStudent
                ? const Padding(
                    padding: EdgeInsets.all(12.0),
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : IconButton(
                    icon: const Icon(Icons.search),
                    onPressed: _findStudent,
                  ),
          ),
          onFieldSubmitted: (_) => _findStudent(),
        ),
      ],
    );
  }

  Widget _buildStudentCard(Student student) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Theme.of(context).colorScheme.primary,
          child: const Icon(Icons.person_rounded, color: Colors.black),
        ),
        title: Text(student.nombre, style: Theme.of(context).textTheme.titleMedium),
        subtitle: Text('Grado: ${student.grado ?? 'N/A'}  |  Código: ${student.codigo}'),
        trailing: IconButton(
          icon: Icon(Icons.clear, color: Colors.red.shade400),
          tooltip: 'Limpiar estudiante',
          onPressed: () {
            setState(() {
              _foundStudent = null;
              _booksToLoan.clear(); 
              _studentCodeController.clear();
              _studentFocusNode.requestFocus();
            });
          },
        ),
      ),
    );
  }

  Widget _buildBookSearcher() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Paso 2: Buscar Libros',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _bookCodeController,
          focusNode: _bookFocusNode,
          decoration: InputDecoration(
            labelText: 'Escanear o Escribir Código de Libro',
            suffixIcon: _isLoadingBook
                ? const Padding(
                    padding: EdgeInsets.all(12.0),
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: _findAndAddBook,
                  ),
          ),
          onFieldSubmitted: (_) => _findAndAddBook(), 
        ),
      ],
    );
  }

  Widget _buildLoanList() {
    if (_booksToLoan.isEmpty) {
      return const SizedBox.shrink();
    }
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Libros a prestar (${_booksToLoan.length}):',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        Column(
          children: _booksToLoan.map((book) {
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 4.0),
              child: ListTile(
                leading: const Icon(Icons.book_outlined),
                title: Text(book.titulo),
                subtitle: Text('Código: ${book.codigo}'),
                trailing: IconButton(
                  icon: Icon(Icons.remove_circle_outline, color: Colors.red.shade300),
                  tooltip: 'Quitar de la lista',
                  onPressed: () => _removeBook(book),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}