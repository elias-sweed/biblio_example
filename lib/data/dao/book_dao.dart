import 'package:drift/drift.dart';
import 'package:biblioteca_jp/data/database.dart';

part 'book_dao.g.dart';

@DriftAccessor(tables: [Books])
class BooksDao extends DatabaseAccessor<AppDatabase> with _$BooksDaoMixin {
  BooksDao(super.db); // Constructor

  // --- MÉTODO ACTUALIZADO (Stream) ---
  Stream<List<Book>> getAllBooks() => select(books).watch();

  // --- RESTO DE MÉTODOS (CRUD) ---
  
  // Buscar un libro por su código
  Future<Book?> getBookByCodigo(String codigo) =>
      (select(books)..where((tbl) => tbl.codigo.equals(codigo))).getSingleOrNull();

  // Insertar un nuevo libro
  Future<int> insertBook(BooksCompanion book) => into(books).insert(book);
  
  // --- MÉTODO CORREGIDO ---
  // Actualizar un libro existente
  // Usamos (update..where..write) en lugar de (replace)
  // Esto solo actualiza los campos presentes en el 'companion'
  Future<int> updateBook(BooksCompanion book) => 
      (update(books)..where((t) => t.id.equals(book.id.value))).write(book);
  
  // Borrar un libro
  Future<int> deleteBook(BooksCompanion book) => delete(books).delete(book);
}