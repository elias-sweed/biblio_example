import 'package:drift/drift.dart';
import 'package:biblioteca_jp/data/database.dart';

part 'loan_dao.g.dart';

@DriftAccessor(tables: [Loans, Students, Books])
class LoansDao extends DatabaseAccessor<AppDatabase> with _$LoansDaoMixin {
  LoansDao(super.db); // Constructor
  
  // --- Métodos de Préstamo (CRUD) ---

  // Insertar un nuevo préstamo
  Future<int> insertLoan(LoansCompanion loan) => into(loans).insert(loan);

  // Actualizar un préstamo (para marcarlo como devuelto)
  // Usamos 'update' y 'where' para actualizar solo el ID correspondiente
  Future<int> updateLoan(LoansCompanion loan) => 
      (update(loans)..where((t) => t.id.equals(loan.id.value))).write(loan);

  // --- Métodos de Consulta ---

  // Obtener préstamos activos (en tiempo real)
  Stream<List<Loan>> watchActiveLoans() =>
      (select(loans)..where((tbl) => tbl.estado.equals('Activo'))).watch();

  // Buscar un préstamo activo por el CÓDIGO DEL LIBRO
  // (Esto será vital para la pantalla de Devoluciones)
  Future<Loan?> getActiveLoanByBookCode(String bookCode) async {
    // 1. Encontrar el libro por su código
    final bookQuery = select(books)..where((b) => b.codigo.equals(bookCode));
    final book = await bookQuery.getSingleOrNull();
    
    if (book == null) return null; // Si el libro no existe, no hay préstamo

    // 2. Buscar el préstamo activo usando el ID del libro
    final loanQuery = select(loans)
          ..where((l) => l.bookId.equals(book.id))
          ..where((l) => l.estado.equals('Activo'));
          
    return loanQuery.getSingleOrNull();
  }
}