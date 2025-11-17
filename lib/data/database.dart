import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

//Importa los DAOs
import 'dao/student_dao.dart';
import 'dao/book_dao.dart';
import 'dao/loan_dao.dart';

part 'database.g.dart';

//Definición de tablas

@DataClassName('Student') // Tabla: Estudiantes
class Students extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get codigo => text().unique()();
  TextColumn get nombre => text().withLength(min: 1, max: 100)();
  TextColumn get grado => text().nullable()();
  TextColumn get telefono => text().nullable()();
  TextColumn get observaciones => text().nullable()();
}

@DataClassName('Book') // Tabla: Libros
class Books extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get codigo => text().unique()();
  TextColumn get titulo => text().named('titulo').withLength(min: 1)();
  TextColumn get autor => text().nullable()();
  TextColumn get editorial => text().nullable()();
  IntColumn get anio => integer().nullable()();
  TextColumn get ubicacion => text().nullable()();
  TextColumn get estado => text().withDefault(const Constant('Disponible'))();
  TextColumn get observaciones => text().nullable()();
}

@DataClassName('Loan') // Tabla: Préstamos
class Loans extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get studentId =>
      integer().customConstraint('REFERENCES students(id) NOT NULL')();
  IntColumn get bookId =>
      integer().customConstraint('REFERENCES books(id) NOT NULL')();

  DateTimeColumn get fechaPrestamo => dateTime()();
  DateTimeColumn get fechaDevolucionPrevista => dateTime()();
  DateTimeColumn get fechaDevolucionReal => dateTime().nullable()();

  RealColumn get multa => real().withDefault(const Constant(0.0))();
  TextColumn get estado => text().withDefault(const Constant('Activo'))();
}

//Base de datos principal
@DriftDatabase(
  tables: [Students, Books, Loans],
  daos: [StudentsDao, BooksDao, LoansDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());
  @override
  int get schemaVersion => 1;
}

//Conexión a la BD local
LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'biblioteca.db'));

    //Base de datos local con soporte multi-hilo
    return NativeDatabase.createInBackground(file);
  });
}