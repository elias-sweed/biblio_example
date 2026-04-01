import 'package:drift/drift.dart';
import 'package:biblioteca_jp/data/database.dart';

// El 'part' apunta al archivo que generará Drift
part 'student_dao.g.dart'; 

@DriftAccessor(tables: [Students])
class StudentsDao extends DatabaseAccessor<AppDatabase> with _$StudentsDaoMixin {
  // Constructor usa super-parameters
  StudentsDao(super.db); 

  // --- MÉTODO ACTUALIZADO ---
  // Ahora devuelve un Stream para que la UI se actualice sola.
  Stream<List<Student>> getAllStudents() => select(students).watch();
  
  // --- RESTO DE MÉTODOS (CRUD) ---
  
  // Buscar un estudiante por su código
  Future<Student?> getStudentByCodigo(String codigo) => 
      (select(students)..where((tbl) => tbl.codigo.equals(codigo))).getSingleOrNull();
  
  // Insertar un nuevo estudiante
  Future<int> insertStudent(StudentsCompanion student) => into(students).insert(student);
  
  // Actualizar un estudiante existente
  Future<bool> updateStudent(StudentsCompanion student) => update(students).replace(student);
  
  // Borrar un estudiante
  Future<int> deleteStudent(StudentsCompanion student) => delete(students).delete(student);
}