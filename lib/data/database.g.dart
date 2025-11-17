// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $StudentsTable extends Students with TableInfo<$StudentsTable, Student> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _codigoMeta = const VerificationMeta('codigo');
  @override
  late final GeneratedColumn<String> codigo = GeneratedColumn<String>(
    'codigo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gradoMeta = const VerificationMeta('grado');
  @override
  late final GeneratedColumn<String> grado = GeneratedColumn<String>(
    'grado',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _telefonoMeta = const VerificationMeta(
    'telefono',
  );
  @override
  late final GeneratedColumn<String> telefono = GeneratedColumn<String>(
    'telefono',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _observacionesMeta = const VerificationMeta(
    'observaciones',
  );
  @override
  late final GeneratedColumn<String> observaciones = GeneratedColumn<String>(
    'observaciones',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    codigo,
    nombre,
    grado,
    telefono,
    observaciones,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'students';
  @override
  VerificationContext validateIntegrity(
    Insertable<Student> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('codigo')) {
      context.handle(
        _codigoMeta,
        codigo.isAcceptableOrUnknown(data['codigo']!, _codigoMeta),
      );
    } else if (isInserting) {
      context.missing(_codigoMeta);
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('grado')) {
      context.handle(
        _gradoMeta,
        grado.isAcceptableOrUnknown(data['grado']!, _gradoMeta),
      );
    }
    if (data.containsKey('telefono')) {
      context.handle(
        _telefonoMeta,
        telefono.isAcceptableOrUnknown(data['telefono']!, _telefonoMeta),
      );
    }
    if (data.containsKey('observaciones')) {
      context.handle(
        _observacionesMeta,
        observaciones.isAcceptableOrUnknown(
          data['observaciones']!,
          _observacionesMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Student map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Student(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      codigo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}codigo'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      grado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}grado'],
      ),
      telefono: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}telefono'],
      ),
      observaciones: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observaciones'],
      ),
    );
  }

  @override
  $StudentsTable createAlias(String alias) {
    return $StudentsTable(attachedDatabase, alias);
  }
}

class Student extends DataClass implements Insertable<Student> {
  final int id;
  final String codigo;
  final String nombre;
  final String? grado;
  final String? telefono;
  final String? observaciones;
  const Student({
    required this.id,
    required this.codigo,
    required this.nombre,
    this.grado,
    this.telefono,
    this.observaciones,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['codigo'] = Variable<String>(codigo);
    map['nombre'] = Variable<String>(nombre);
    if (!nullToAbsent || grado != null) {
      map['grado'] = Variable<String>(grado);
    }
    if (!nullToAbsent || telefono != null) {
      map['telefono'] = Variable<String>(telefono);
    }
    if (!nullToAbsent || observaciones != null) {
      map['observaciones'] = Variable<String>(observaciones);
    }
    return map;
  }

  StudentsCompanion toCompanion(bool nullToAbsent) {
    return StudentsCompanion(
      id: Value(id),
      codigo: Value(codigo),
      nombre: Value(nombre),
      grado: grado == null && nullToAbsent
          ? const Value.absent()
          : Value(grado),
      telefono: telefono == null && nullToAbsent
          ? const Value.absent()
          : Value(telefono),
      observaciones: observaciones == null && nullToAbsent
          ? const Value.absent()
          : Value(observaciones),
    );
  }

  factory Student.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Student(
      id: serializer.fromJson<int>(json['id']),
      codigo: serializer.fromJson<String>(json['codigo']),
      nombre: serializer.fromJson<String>(json['nombre']),
      grado: serializer.fromJson<String?>(json['grado']),
      telefono: serializer.fromJson<String?>(json['telefono']),
      observaciones: serializer.fromJson<String?>(json['observaciones']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'codigo': serializer.toJson<String>(codigo),
      'nombre': serializer.toJson<String>(nombre),
      'grado': serializer.toJson<String?>(grado),
      'telefono': serializer.toJson<String?>(telefono),
      'observaciones': serializer.toJson<String?>(observaciones),
    };
  }

  Student copyWith({
    int? id,
    String? codigo,
    String? nombre,
    Value<String?> grado = const Value.absent(),
    Value<String?> telefono = const Value.absent(),
    Value<String?> observaciones = const Value.absent(),
  }) => Student(
    id: id ?? this.id,
    codigo: codigo ?? this.codigo,
    nombre: nombre ?? this.nombre,
    grado: grado.present ? grado.value : this.grado,
    telefono: telefono.present ? telefono.value : this.telefono,
    observaciones: observaciones.present
        ? observaciones.value
        : this.observaciones,
  );
  Student copyWithCompanion(StudentsCompanion data) {
    return Student(
      id: data.id.present ? data.id.value : this.id,
      codigo: data.codigo.present ? data.codigo.value : this.codigo,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      grado: data.grado.present ? data.grado.value : this.grado,
      telefono: data.telefono.present ? data.telefono.value : this.telefono,
      observaciones: data.observaciones.present
          ? data.observaciones.value
          : this.observaciones,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Student(')
          ..write('id: $id, ')
          ..write('codigo: $codigo, ')
          ..write('nombre: $nombre, ')
          ..write('grado: $grado, ')
          ..write('telefono: $telefono, ')
          ..write('observaciones: $observaciones')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, codigo, nombre, grado, telefono, observaciones);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Student &&
          other.id == this.id &&
          other.codigo == this.codigo &&
          other.nombre == this.nombre &&
          other.grado == this.grado &&
          other.telefono == this.telefono &&
          other.observaciones == this.observaciones);
}

class StudentsCompanion extends UpdateCompanion<Student> {
  final Value<int> id;
  final Value<String> codigo;
  final Value<String> nombre;
  final Value<String?> grado;
  final Value<String?> telefono;
  final Value<String?> observaciones;
  const StudentsCompanion({
    this.id = const Value.absent(),
    this.codigo = const Value.absent(),
    this.nombre = const Value.absent(),
    this.grado = const Value.absent(),
    this.telefono = const Value.absent(),
    this.observaciones = const Value.absent(),
  });
  StudentsCompanion.insert({
    this.id = const Value.absent(),
    required String codigo,
    required String nombre,
    this.grado = const Value.absent(),
    this.telefono = const Value.absent(),
    this.observaciones = const Value.absent(),
  }) : codigo = Value(codigo),
       nombre = Value(nombre);
  static Insertable<Student> custom({
    Expression<int>? id,
    Expression<String>? codigo,
    Expression<String>? nombre,
    Expression<String>? grado,
    Expression<String>? telefono,
    Expression<String>? observaciones,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (codigo != null) 'codigo': codigo,
      if (nombre != null) 'nombre': nombre,
      if (grado != null) 'grado': grado,
      if (telefono != null) 'telefono': telefono,
      if (observaciones != null) 'observaciones': observaciones,
    });
  }

  StudentsCompanion copyWith({
    Value<int>? id,
    Value<String>? codigo,
    Value<String>? nombre,
    Value<String?>? grado,
    Value<String?>? telefono,
    Value<String?>? observaciones,
  }) {
    return StudentsCompanion(
      id: id ?? this.id,
      codigo: codigo ?? this.codigo,
      nombre: nombre ?? this.nombre,
      grado: grado ?? this.grado,
      telefono: telefono ?? this.telefono,
      observaciones: observaciones ?? this.observaciones,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (codigo.present) {
      map['codigo'] = Variable<String>(codigo.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (grado.present) {
      map['grado'] = Variable<String>(grado.value);
    }
    if (telefono.present) {
      map['telefono'] = Variable<String>(telefono.value);
    }
    if (observaciones.present) {
      map['observaciones'] = Variable<String>(observaciones.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StudentsCompanion(')
          ..write('id: $id, ')
          ..write('codigo: $codigo, ')
          ..write('nombre: $nombre, ')
          ..write('grado: $grado, ')
          ..write('telefono: $telefono, ')
          ..write('observaciones: $observaciones')
          ..write(')'))
        .toString();
  }
}

class $BooksTable extends Books with TableInfo<$BooksTable, Book> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BooksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _codigoMeta = const VerificationMeta('codigo');
  @override
  late final GeneratedColumn<String> codigo = GeneratedColumn<String>(
    'codigo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _tituloMeta = const VerificationMeta('titulo');
  @override
  late final GeneratedColumn<String> titulo = GeneratedColumn<String>(
    'titulo',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(minTextLength: 1),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _autorMeta = const VerificationMeta('autor');
  @override
  late final GeneratedColumn<String> autor = GeneratedColumn<String>(
    'autor',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _editorialMeta = const VerificationMeta(
    'editorial',
  );
  @override
  late final GeneratedColumn<String> editorial = GeneratedColumn<String>(
    'editorial',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _anioMeta = const VerificationMeta('anio');
  @override
  late final GeneratedColumn<int> anio = GeneratedColumn<int>(
    'anio',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ubicacionMeta = const VerificationMeta(
    'ubicacion',
  );
  @override
  late final GeneratedColumn<String> ubicacion = GeneratedColumn<String>(
    'ubicacion',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<String> estado = GeneratedColumn<String>(
    'estado',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Disponible'),
  );
  static const VerificationMeta _observacionesMeta = const VerificationMeta(
    'observaciones',
  );
  @override
  late final GeneratedColumn<String> observaciones = GeneratedColumn<String>(
    'observaciones',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    codigo,
    titulo,
    autor,
    editorial,
    anio,
    ubicacion,
    estado,
    observaciones,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'books';
  @override
  VerificationContext validateIntegrity(
    Insertable<Book> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('codigo')) {
      context.handle(
        _codigoMeta,
        codigo.isAcceptableOrUnknown(data['codigo']!, _codigoMeta),
      );
    } else if (isInserting) {
      context.missing(_codigoMeta);
    }
    if (data.containsKey('titulo')) {
      context.handle(
        _tituloMeta,
        titulo.isAcceptableOrUnknown(data['titulo']!, _tituloMeta),
      );
    } else if (isInserting) {
      context.missing(_tituloMeta);
    }
    if (data.containsKey('autor')) {
      context.handle(
        _autorMeta,
        autor.isAcceptableOrUnknown(data['autor']!, _autorMeta),
      );
    }
    if (data.containsKey('editorial')) {
      context.handle(
        _editorialMeta,
        editorial.isAcceptableOrUnknown(data['editorial']!, _editorialMeta),
      );
    }
    if (data.containsKey('anio')) {
      context.handle(
        _anioMeta,
        anio.isAcceptableOrUnknown(data['anio']!, _anioMeta),
      );
    }
    if (data.containsKey('ubicacion')) {
      context.handle(
        _ubicacionMeta,
        ubicacion.isAcceptableOrUnknown(data['ubicacion']!, _ubicacionMeta),
      );
    }
    if (data.containsKey('estado')) {
      context.handle(
        _estadoMeta,
        estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta),
      );
    }
    if (data.containsKey('observaciones')) {
      context.handle(
        _observacionesMeta,
        observaciones.isAcceptableOrUnknown(
          data['observaciones']!,
          _observacionesMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Book map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Book(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      codigo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}codigo'],
      )!,
      titulo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}titulo'],
      )!,
      autor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}autor'],
      ),
      editorial: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}editorial'],
      ),
      anio: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}anio'],
      ),
      ubicacion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ubicacion'],
      ),
      estado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estado'],
      )!,
      observaciones: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observaciones'],
      ),
    );
  }

  @override
  $BooksTable createAlias(String alias) {
    return $BooksTable(attachedDatabase, alias);
  }
}

class Book extends DataClass implements Insertable<Book> {
  final int id;
  final String codigo;
  final String titulo;
  final String? autor;
  final String? editorial;
  final int? anio;
  final String? ubicacion;
  final String estado;
  final String? observaciones;
  const Book({
    required this.id,
    required this.codigo,
    required this.titulo,
    this.autor,
    this.editorial,
    this.anio,
    this.ubicacion,
    required this.estado,
    this.observaciones,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['codigo'] = Variable<String>(codigo);
    map['titulo'] = Variable<String>(titulo);
    if (!nullToAbsent || autor != null) {
      map['autor'] = Variable<String>(autor);
    }
    if (!nullToAbsent || editorial != null) {
      map['editorial'] = Variable<String>(editorial);
    }
    if (!nullToAbsent || anio != null) {
      map['anio'] = Variable<int>(anio);
    }
    if (!nullToAbsent || ubicacion != null) {
      map['ubicacion'] = Variable<String>(ubicacion);
    }
    map['estado'] = Variable<String>(estado);
    if (!nullToAbsent || observaciones != null) {
      map['observaciones'] = Variable<String>(observaciones);
    }
    return map;
  }

  BooksCompanion toCompanion(bool nullToAbsent) {
    return BooksCompanion(
      id: Value(id),
      codigo: Value(codigo),
      titulo: Value(titulo),
      autor: autor == null && nullToAbsent
          ? const Value.absent()
          : Value(autor),
      editorial: editorial == null && nullToAbsent
          ? const Value.absent()
          : Value(editorial),
      anio: anio == null && nullToAbsent ? const Value.absent() : Value(anio),
      ubicacion: ubicacion == null && nullToAbsent
          ? const Value.absent()
          : Value(ubicacion),
      estado: Value(estado),
      observaciones: observaciones == null && nullToAbsent
          ? const Value.absent()
          : Value(observaciones),
    );
  }

  factory Book.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Book(
      id: serializer.fromJson<int>(json['id']),
      codigo: serializer.fromJson<String>(json['codigo']),
      titulo: serializer.fromJson<String>(json['titulo']),
      autor: serializer.fromJson<String?>(json['autor']),
      editorial: serializer.fromJson<String?>(json['editorial']),
      anio: serializer.fromJson<int?>(json['anio']),
      ubicacion: serializer.fromJson<String?>(json['ubicacion']),
      estado: serializer.fromJson<String>(json['estado']),
      observaciones: serializer.fromJson<String?>(json['observaciones']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'codigo': serializer.toJson<String>(codigo),
      'titulo': serializer.toJson<String>(titulo),
      'autor': serializer.toJson<String?>(autor),
      'editorial': serializer.toJson<String?>(editorial),
      'anio': serializer.toJson<int?>(anio),
      'ubicacion': serializer.toJson<String?>(ubicacion),
      'estado': serializer.toJson<String>(estado),
      'observaciones': serializer.toJson<String?>(observaciones),
    };
  }

  Book copyWith({
    int? id,
    String? codigo,
    String? titulo,
    Value<String?> autor = const Value.absent(),
    Value<String?> editorial = const Value.absent(),
    Value<int?> anio = const Value.absent(),
    Value<String?> ubicacion = const Value.absent(),
    String? estado,
    Value<String?> observaciones = const Value.absent(),
  }) => Book(
    id: id ?? this.id,
    codigo: codigo ?? this.codigo,
    titulo: titulo ?? this.titulo,
    autor: autor.present ? autor.value : this.autor,
    editorial: editorial.present ? editorial.value : this.editorial,
    anio: anio.present ? anio.value : this.anio,
    ubicacion: ubicacion.present ? ubicacion.value : this.ubicacion,
    estado: estado ?? this.estado,
    observaciones: observaciones.present
        ? observaciones.value
        : this.observaciones,
  );
  Book copyWithCompanion(BooksCompanion data) {
    return Book(
      id: data.id.present ? data.id.value : this.id,
      codigo: data.codigo.present ? data.codigo.value : this.codigo,
      titulo: data.titulo.present ? data.titulo.value : this.titulo,
      autor: data.autor.present ? data.autor.value : this.autor,
      editorial: data.editorial.present ? data.editorial.value : this.editorial,
      anio: data.anio.present ? data.anio.value : this.anio,
      ubicacion: data.ubicacion.present ? data.ubicacion.value : this.ubicacion,
      estado: data.estado.present ? data.estado.value : this.estado,
      observaciones: data.observaciones.present
          ? data.observaciones.value
          : this.observaciones,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Book(')
          ..write('id: $id, ')
          ..write('codigo: $codigo, ')
          ..write('titulo: $titulo, ')
          ..write('autor: $autor, ')
          ..write('editorial: $editorial, ')
          ..write('anio: $anio, ')
          ..write('ubicacion: $ubicacion, ')
          ..write('estado: $estado, ')
          ..write('observaciones: $observaciones')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    codigo,
    titulo,
    autor,
    editorial,
    anio,
    ubicacion,
    estado,
    observaciones,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Book &&
          other.id == this.id &&
          other.codigo == this.codigo &&
          other.titulo == this.titulo &&
          other.autor == this.autor &&
          other.editorial == this.editorial &&
          other.anio == this.anio &&
          other.ubicacion == this.ubicacion &&
          other.estado == this.estado &&
          other.observaciones == this.observaciones);
}

class BooksCompanion extends UpdateCompanion<Book> {
  final Value<int> id;
  final Value<String> codigo;
  final Value<String> titulo;
  final Value<String?> autor;
  final Value<String?> editorial;
  final Value<int?> anio;
  final Value<String?> ubicacion;
  final Value<String> estado;
  final Value<String?> observaciones;
  const BooksCompanion({
    this.id = const Value.absent(),
    this.codigo = const Value.absent(),
    this.titulo = const Value.absent(),
    this.autor = const Value.absent(),
    this.editorial = const Value.absent(),
    this.anio = const Value.absent(),
    this.ubicacion = const Value.absent(),
    this.estado = const Value.absent(),
    this.observaciones = const Value.absent(),
  });
  BooksCompanion.insert({
    this.id = const Value.absent(),
    required String codigo,
    required String titulo,
    this.autor = const Value.absent(),
    this.editorial = const Value.absent(),
    this.anio = const Value.absent(),
    this.ubicacion = const Value.absent(),
    this.estado = const Value.absent(),
    this.observaciones = const Value.absent(),
  }) : codigo = Value(codigo),
       titulo = Value(titulo);
  static Insertable<Book> custom({
    Expression<int>? id,
    Expression<String>? codigo,
    Expression<String>? titulo,
    Expression<String>? autor,
    Expression<String>? editorial,
    Expression<int>? anio,
    Expression<String>? ubicacion,
    Expression<String>? estado,
    Expression<String>? observaciones,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (codigo != null) 'codigo': codigo,
      if (titulo != null) 'titulo': titulo,
      if (autor != null) 'autor': autor,
      if (editorial != null) 'editorial': editorial,
      if (anio != null) 'anio': anio,
      if (ubicacion != null) 'ubicacion': ubicacion,
      if (estado != null) 'estado': estado,
      if (observaciones != null) 'observaciones': observaciones,
    });
  }

  BooksCompanion copyWith({
    Value<int>? id,
    Value<String>? codigo,
    Value<String>? titulo,
    Value<String?>? autor,
    Value<String?>? editorial,
    Value<int?>? anio,
    Value<String?>? ubicacion,
    Value<String>? estado,
    Value<String?>? observaciones,
  }) {
    return BooksCompanion(
      id: id ?? this.id,
      codigo: codigo ?? this.codigo,
      titulo: titulo ?? this.titulo,
      autor: autor ?? this.autor,
      editorial: editorial ?? this.editorial,
      anio: anio ?? this.anio,
      ubicacion: ubicacion ?? this.ubicacion,
      estado: estado ?? this.estado,
      observaciones: observaciones ?? this.observaciones,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (codigo.present) {
      map['codigo'] = Variable<String>(codigo.value);
    }
    if (titulo.present) {
      map['titulo'] = Variable<String>(titulo.value);
    }
    if (autor.present) {
      map['autor'] = Variable<String>(autor.value);
    }
    if (editorial.present) {
      map['editorial'] = Variable<String>(editorial.value);
    }
    if (anio.present) {
      map['anio'] = Variable<int>(anio.value);
    }
    if (ubicacion.present) {
      map['ubicacion'] = Variable<String>(ubicacion.value);
    }
    if (estado.present) {
      map['estado'] = Variable<String>(estado.value);
    }
    if (observaciones.present) {
      map['observaciones'] = Variable<String>(observaciones.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BooksCompanion(')
          ..write('id: $id, ')
          ..write('codigo: $codigo, ')
          ..write('titulo: $titulo, ')
          ..write('autor: $autor, ')
          ..write('editorial: $editorial, ')
          ..write('anio: $anio, ')
          ..write('ubicacion: $ubicacion, ')
          ..write('estado: $estado, ')
          ..write('observaciones: $observaciones')
          ..write(')'))
        .toString();
  }
}

class $LoansTable extends Loans with TableInfo<$LoansTable, Loan> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LoansTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _studentIdMeta = const VerificationMeta(
    'studentId',
  );
  @override
  late final GeneratedColumn<int> studentId = GeneratedColumn<int>(
    'student_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'REFERENCES students(id) NOT NULL',
  );
  static const VerificationMeta _bookIdMeta = const VerificationMeta('bookId');
  @override
  late final GeneratedColumn<int> bookId = GeneratedColumn<int>(
    'book_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'REFERENCES books(id) NOT NULL',
  );
  static const VerificationMeta _fechaPrestamoMeta = const VerificationMeta(
    'fechaPrestamo',
  );
  @override
  late final GeneratedColumn<DateTime> fechaPrestamo =
      GeneratedColumn<DateTime>(
        'fecha_prestamo',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _fechaDevolucionPrevistaMeta =
      const VerificationMeta('fechaDevolucionPrevista');
  @override
  late final GeneratedColumn<DateTime> fechaDevolucionPrevista =
      GeneratedColumn<DateTime>(
        'fecha_devolucion_prevista',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _fechaDevolucionRealMeta =
      const VerificationMeta('fechaDevolucionReal');
  @override
  late final GeneratedColumn<DateTime> fechaDevolucionReal =
      GeneratedColumn<DateTime>(
        'fecha_devolucion_real',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _multaMeta = const VerificationMeta('multa');
  @override
  late final GeneratedColumn<double> multa = GeneratedColumn<double>(
    'multa',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<String> estado = GeneratedColumn<String>(
    'estado',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Activo'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    studentId,
    bookId,
    fechaPrestamo,
    fechaDevolucionPrevista,
    fechaDevolucionReal,
    multa,
    estado,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'loans';
  @override
  VerificationContext validateIntegrity(
    Insertable<Loan> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIdMeta);
    }
    if (data.containsKey('book_id')) {
      context.handle(
        _bookIdMeta,
        bookId.isAcceptableOrUnknown(data['book_id']!, _bookIdMeta),
      );
    } else if (isInserting) {
      context.missing(_bookIdMeta);
    }
    if (data.containsKey('fecha_prestamo')) {
      context.handle(
        _fechaPrestamoMeta,
        fechaPrestamo.isAcceptableOrUnknown(
          data['fecha_prestamo']!,
          _fechaPrestamoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaPrestamoMeta);
    }
    if (data.containsKey('fecha_devolucion_prevista')) {
      context.handle(
        _fechaDevolucionPrevistaMeta,
        fechaDevolucionPrevista.isAcceptableOrUnknown(
          data['fecha_devolucion_prevista']!,
          _fechaDevolucionPrevistaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaDevolucionPrevistaMeta);
    }
    if (data.containsKey('fecha_devolucion_real')) {
      context.handle(
        _fechaDevolucionRealMeta,
        fechaDevolucionReal.isAcceptableOrUnknown(
          data['fecha_devolucion_real']!,
          _fechaDevolucionRealMeta,
        ),
      );
    }
    if (data.containsKey('multa')) {
      context.handle(
        _multaMeta,
        multa.isAcceptableOrUnknown(data['multa']!, _multaMeta),
      );
    }
    if (data.containsKey('estado')) {
      context.handle(
        _estadoMeta,
        estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Loan map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Loan(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      studentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}student_id'],
      )!,
      bookId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}book_id'],
      )!,
      fechaPrestamo: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_prestamo'],
      )!,
      fechaDevolucionPrevista: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_devolucion_prevista'],
      )!,
      fechaDevolucionReal: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_devolucion_real'],
      ),
      multa: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}multa'],
      )!,
      estado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estado'],
      )!,
    );
  }

  @override
  $LoansTable createAlias(String alias) {
    return $LoansTable(attachedDatabase, alias);
  }
}

class Loan extends DataClass implements Insertable<Loan> {
  final int id;
  final int studentId;
  final int bookId;
  final DateTime fechaPrestamo;
  final DateTime fechaDevolucionPrevista;
  final DateTime? fechaDevolucionReal;
  final double multa;
  final String estado;
  const Loan({
    required this.id,
    required this.studentId,
    required this.bookId,
    required this.fechaPrestamo,
    required this.fechaDevolucionPrevista,
    this.fechaDevolucionReal,
    required this.multa,
    required this.estado,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['student_id'] = Variable<int>(studentId);
    map['book_id'] = Variable<int>(bookId);
    map['fecha_prestamo'] = Variable<DateTime>(fechaPrestamo);
    map['fecha_devolucion_prevista'] = Variable<DateTime>(
      fechaDevolucionPrevista,
    );
    if (!nullToAbsent || fechaDevolucionReal != null) {
      map['fecha_devolucion_real'] = Variable<DateTime>(fechaDevolucionReal);
    }
    map['multa'] = Variable<double>(multa);
    map['estado'] = Variable<String>(estado);
    return map;
  }

  LoansCompanion toCompanion(bool nullToAbsent) {
    return LoansCompanion(
      id: Value(id),
      studentId: Value(studentId),
      bookId: Value(bookId),
      fechaPrestamo: Value(fechaPrestamo),
      fechaDevolucionPrevista: Value(fechaDevolucionPrevista),
      fechaDevolucionReal: fechaDevolucionReal == null && nullToAbsent
          ? const Value.absent()
          : Value(fechaDevolucionReal),
      multa: Value(multa),
      estado: Value(estado),
    );
  }

  factory Loan.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Loan(
      id: serializer.fromJson<int>(json['id']),
      studentId: serializer.fromJson<int>(json['studentId']),
      bookId: serializer.fromJson<int>(json['bookId']),
      fechaPrestamo: serializer.fromJson<DateTime>(json['fechaPrestamo']),
      fechaDevolucionPrevista: serializer.fromJson<DateTime>(
        json['fechaDevolucionPrevista'],
      ),
      fechaDevolucionReal: serializer.fromJson<DateTime?>(
        json['fechaDevolucionReal'],
      ),
      multa: serializer.fromJson<double>(json['multa']),
      estado: serializer.fromJson<String>(json['estado']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'studentId': serializer.toJson<int>(studentId),
      'bookId': serializer.toJson<int>(bookId),
      'fechaPrestamo': serializer.toJson<DateTime>(fechaPrestamo),
      'fechaDevolucionPrevista': serializer.toJson<DateTime>(
        fechaDevolucionPrevista,
      ),
      'fechaDevolucionReal': serializer.toJson<DateTime?>(fechaDevolucionReal),
      'multa': serializer.toJson<double>(multa),
      'estado': serializer.toJson<String>(estado),
    };
  }

  Loan copyWith({
    int? id,
    int? studentId,
    int? bookId,
    DateTime? fechaPrestamo,
    DateTime? fechaDevolucionPrevista,
    Value<DateTime?> fechaDevolucionReal = const Value.absent(),
    double? multa,
    String? estado,
  }) => Loan(
    id: id ?? this.id,
    studentId: studentId ?? this.studentId,
    bookId: bookId ?? this.bookId,
    fechaPrestamo: fechaPrestamo ?? this.fechaPrestamo,
    fechaDevolucionPrevista:
        fechaDevolucionPrevista ?? this.fechaDevolucionPrevista,
    fechaDevolucionReal: fechaDevolucionReal.present
        ? fechaDevolucionReal.value
        : this.fechaDevolucionReal,
    multa: multa ?? this.multa,
    estado: estado ?? this.estado,
  );
  Loan copyWithCompanion(LoansCompanion data) {
    return Loan(
      id: data.id.present ? data.id.value : this.id,
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
      bookId: data.bookId.present ? data.bookId.value : this.bookId,
      fechaPrestamo: data.fechaPrestamo.present
          ? data.fechaPrestamo.value
          : this.fechaPrestamo,
      fechaDevolucionPrevista: data.fechaDevolucionPrevista.present
          ? data.fechaDevolucionPrevista.value
          : this.fechaDevolucionPrevista,
      fechaDevolucionReal: data.fechaDevolucionReal.present
          ? data.fechaDevolucionReal.value
          : this.fechaDevolucionReal,
      multa: data.multa.present ? data.multa.value : this.multa,
      estado: data.estado.present ? data.estado.value : this.estado,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Loan(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('bookId: $bookId, ')
          ..write('fechaPrestamo: $fechaPrestamo, ')
          ..write('fechaDevolucionPrevista: $fechaDevolucionPrevista, ')
          ..write('fechaDevolucionReal: $fechaDevolucionReal, ')
          ..write('multa: $multa, ')
          ..write('estado: $estado')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    studentId,
    bookId,
    fechaPrestamo,
    fechaDevolucionPrevista,
    fechaDevolucionReal,
    multa,
    estado,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Loan &&
          other.id == this.id &&
          other.studentId == this.studentId &&
          other.bookId == this.bookId &&
          other.fechaPrestamo == this.fechaPrestamo &&
          other.fechaDevolucionPrevista == this.fechaDevolucionPrevista &&
          other.fechaDevolucionReal == this.fechaDevolucionReal &&
          other.multa == this.multa &&
          other.estado == this.estado);
}

class LoansCompanion extends UpdateCompanion<Loan> {
  final Value<int> id;
  final Value<int> studentId;
  final Value<int> bookId;
  final Value<DateTime> fechaPrestamo;
  final Value<DateTime> fechaDevolucionPrevista;
  final Value<DateTime?> fechaDevolucionReal;
  final Value<double> multa;
  final Value<String> estado;
  const LoansCompanion({
    this.id = const Value.absent(),
    this.studentId = const Value.absent(),
    this.bookId = const Value.absent(),
    this.fechaPrestamo = const Value.absent(),
    this.fechaDevolucionPrevista = const Value.absent(),
    this.fechaDevolucionReal = const Value.absent(),
    this.multa = const Value.absent(),
    this.estado = const Value.absent(),
  });
  LoansCompanion.insert({
    this.id = const Value.absent(),
    required int studentId,
    required int bookId,
    required DateTime fechaPrestamo,
    required DateTime fechaDevolucionPrevista,
    this.fechaDevolucionReal = const Value.absent(),
    this.multa = const Value.absent(),
    this.estado = const Value.absent(),
  }) : studentId = Value(studentId),
       bookId = Value(bookId),
       fechaPrestamo = Value(fechaPrestamo),
       fechaDevolucionPrevista = Value(fechaDevolucionPrevista);
  static Insertable<Loan> custom({
    Expression<int>? id,
    Expression<int>? studentId,
    Expression<int>? bookId,
    Expression<DateTime>? fechaPrestamo,
    Expression<DateTime>? fechaDevolucionPrevista,
    Expression<DateTime>? fechaDevolucionReal,
    Expression<double>? multa,
    Expression<String>? estado,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (studentId != null) 'student_id': studentId,
      if (bookId != null) 'book_id': bookId,
      if (fechaPrestamo != null) 'fecha_prestamo': fechaPrestamo,
      if (fechaDevolucionPrevista != null)
        'fecha_devolucion_prevista': fechaDevolucionPrevista,
      if (fechaDevolucionReal != null)
        'fecha_devolucion_real': fechaDevolucionReal,
      if (multa != null) 'multa': multa,
      if (estado != null) 'estado': estado,
    });
  }

  LoansCompanion copyWith({
    Value<int>? id,
    Value<int>? studentId,
    Value<int>? bookId,
    Value<DateTime>? fechaPrestamo,
    Value<DateTime>? fechaDevolucionPrevista,
    Value<DateTime?>? fechaDevolucionReal,
    Value<double>? multa,
    Value<String>? estado,
  }) {
    return LoansCompanion(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      bookId: bookId ?? this.bookId,
      fechaPrestamo: fechaPrestamo ?? this.fechaPrestamo,
      fechaDevolucionPrevista:
          fechaDevolucionPrevista ?? this.fechaDevolucionPrevista,
      fechaDevolucionReal: fechaDevolucionReal ?? this.fechaDevolucionReal,
      multa: multa ?? this.multa,
      estado: estado ?? this.estado,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (studentId.present) {
      map['student_id'] = Variable<int>(studentId.value);
    }
    if (bookId.present) {
      map['book_id'] = Variable<int>(bookId.value);
    }
    if (fechaPrestamo.present) {
      map['fecha_prestamo'] = Variable<DateTime>(fechaPrestamo.value);
    }
    if (fechaDevolucionPrevista.present) {
      map['fecha_devolucion_prevista'] = Variable<DateTime>(
        fechaDevolucionPrevista.value,
      );
    }
    if (fechaDevolucionReal.present) {
      map['fecha_devolucion_real'] = Variable<DateTime>(
        fechaDevolucionReal.value,
      );
    }
    if (multa.present) {
      map['multa'] = Variable<double>(multa.value);
    }
    if (estado.present) {
      map['estado'] = Variable<String>(estado.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LoansCompanion(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('bookId: $bookId, ')
          ..write('fechaPrestamo: $fechaPrestamo, ')
          ..write('fechaDevolucionPrevista: $fechaDevolucionPrevista, ')
          ..write('fechaDevolucionReal: $fechaDevolucionReal, ')
          ..write('multa: $multa, ')
          ..write('estado: $estado')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $StudentsTable students = $StudentsTable(this);
  late final $BooksTable books = $BooksTable(this);
  late final $LoansTable loans = $LoansTable(this);
  late final StudentsDao studentsDao = StudentsDao(this as AppDatabase);
  late final BooksDao booksDao = BooksDao(this as AppDatabase);
  late final LoansDao loansDao = LoansDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [students, books, loans];
}

typedef $$StudentsTableCreateCompanionBuilder =
    StudentsCompanion Function({
      Value<int> id,
      required String codigo,
      required String nombre,
      Value<String?> grado,
      Value<String?> telefono,
      Value<String?> observaciones,
    });
typedef $$StudentsTableUpdateCompanionBuilder =
    StudentsCompanion Function({
      Value<int> id,
      Value<String> codigo,
      Value<String> nombre,
      Value<String?> grado,
      Value<String?> telefono,
      Value<String?> observaciones,
    });

final class $$StudentsTableReferences
    extends BaseReferences<_$AppDatabase, $StudentsTable, Student> {
  $$StudentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$LoansTable, List<Loan>> _loansRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.loans,
    aliasName: $_aliasNameGenerator(db.students.id, db.loans.studentId),
  );

  $$LoansTableProcessedTableManager get loansRefs {
    final manager = $$LoansTableTableManager(
      $_db,
      $_db.loans,
    ).filter((f) => f.studentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_loansRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$StudentsTableFilterComposer
    extends Composer<_$AppDatabase, $StudentsTable> {
  $$StudentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get codigo => $composableBuilder(
    column: $table.codigo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get grado => $composableBuilder(
    column: $table.grado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get telefono => $composableBuilder(
    column: $table.telefono,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observaciones => $composableBuilder(
    column: $table.observaciones,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> loansRefs(
    Expression<bool> Function($$LoansTableFilterComposer f) f,
  ) {
    final $$LoansTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.loans,
      getReferencedColumn: (t) => t.studentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoansTableFilterComposer(
            $db: $db,
            $table: $db.loans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$StudentsTableOrderingComposer
    extends Composer<_$AppDatabase, $StudentsTable> {
  $$StudentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get codigo => $composableBuilder(
    column: $table.codigo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get grado => $composableBuilder(
    column: $table.grado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get telefono => $composableBuilder(
    column: $table.telefono,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observaciones => $composableBuilder(
    column: $table.observaciones,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StudentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StudentsTable> {
  $$StudentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get codigo =>
      $composableBuilder(column: $table.codigo, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get grado =>
      $composableBuilder(column: $table.grado, builder: (column) => column);

  GeneratedColumn<String> get telefono =>
      $composableBuilder(column: $table.telefono, builder: (column) => column);

  GeneratedColumn<String> get observaciones => $composableBuilder(
    column: $table.observaciones,
    builder: (column) => column,
  );

  Expression<T> loansRefs<T extends Object>(
    Expression<T> Function($$LoansTableAnnotationComposer a) f,
  ) {
    final $$LoansTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.loans,
      getReferencedColumn: (t) => t.studentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoansTableAnnotationComposer(
            $db: $db,
            $table: $db.loans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$StudentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StudentsTable,
          Student,
          $$StudentsTableFilterComposer,
          $$StudentsTableOrderingComposer,
          $$StudentsTableAnnotationComposer,
          $$StudentsTableCreateCompanionBuilder,
          $$StudentsTableUpdateCompanionBuilder,
          (Student, $$StudentsTableReferences),
          Student,
          PrefetchHooks Function({bool loansRefs})
        > {
  $$StudentsTableTableManager(_$AppDatabase db, $StudentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StudentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StudentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StudentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> codigo = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<String?> grado = const Value.absent(),
                Value<String?> telefono = const Value.absent(),
                Value<String?> observaciones = const Value.absent(),
              }) => StudentsCompanion(
                id: id,
                codigo: codigo,
                nombre: nombre,
                grado: grado,
                telefono: telefono,
                observaciones: observaciones,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String codigo,
                required String nombre,
                Value<String?> grado = const Value.absent(),
                Value<String?> telefono = const Value.absent(),
                Value<String?> observaciones = const Value.absent(),
              }) => StudentsCompanion.insert(
                id: id,
                codigo: codigo,
                nombre: nombre,
                grado: grado,
                telefono: telefono,
                observaciones: observaciones,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$StudentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({loansRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (loansRefs) db.loans],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (loansRefs)
                    await $_getPrefetchedData<Student, $StudentsTable, Loan>(
                      currentTable: table,
                      referencedTable: $$StudentsTableReferences
                          ._loansRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$StudentsTableReferences(db, table, p0).loansRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.studentId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$StudentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StudentsTable,
      Student,
      $$StudentsTableFilterComposer,
      $$StudentsTableOrderingComposer,
      $$StudentsTableAnnotationComposer,
      $$StudentsTableCreateCompanionBuilder,
      $$StudentsTableUpdateCompanionBuilder,
      (Student, $$StudentsTableReferences),
      Student,
      PrefetchHooks Function({bool loansRefs})
    >;
typedef $$BooksTableCreateCompanionBuilder =
    BooksCompanion Function({
      Value<int> id,
      required String codigo,
      required String titulo,
      Value<String?> autor,
      Value<String?> editorial,
      Value<int?> anio,
      Value<String?> ubicacion,
      Value<String> estado,
      Value<String?> observaciones,
    });
typedef $$BooksTableUpdateCompanionBuilder =
    BooksCompanion Function({
      Value<int> id,
      Value<String> codigo,
      Value<String> titulo,
      Value<String?> autor,
      Value<String?> editorial,
      Value<int?> anio,
      Value<String?> ubicacion,
      Value<String> estado,
      Value<String?> observaciones,
    });

final class $$BooksTableReferences
    extends BaseReferences<_$AppDatabase, $BooksTable, Book> {
  $$BooksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$LoansTable, List<Loan>> _loansRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.loans,
    aliasName: $_aliasNameGenerator(db.books.id, db.loans.bookId),
  );

  $$LoansTableProcessedTableManager get loansRefs {
    final manager = $$LoansTableTableManager(
      $_db,
      $_db.loans,
    ).filter((f) => f.bookId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_loansRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$BooksTableFilterComposer extends Composer<_$AppDatabase, $BooksTable> {
  $$BooksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get codigo => $composableBuilder(
    column: $table.codigo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titulo => $composableBuilder(
    column: $table.titulo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get autor => $composableBuilder(
    column: $table.autor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get editorial => $composableBuilder(
    column: $table.editorial,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get anio => $composableBuilder(
    column: $table.anio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ubicacion => $composableBuilder(
    column: $table.ubicacion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observaciones => $composableBuilder(
    column: $table.observaciones,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> loansRefs(
    Expression<bool> Function($$LoansTableFilterComposer f) f,
  ) {
    final $$LoansTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.loans,
      getReferencedColumn: (t) => t.bookId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoansTableFilterComposer(
            $db: $db,
            $table: $db.loans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BooksTableOrderingComposer
    extends Composer<_$AppDatabase, $BooksTable> {
  $$BooksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get codigo => $composableBuilder(
    column: $table.codigo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titulo => $composableBuilder(
    column: $table.titulo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get autor => $composableBuilder(
    column: $table.autor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get editorial => $composableBuilder(
    column: $table.editorial,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get anio => $composableBuilder(
    column: $table.anio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ubicacion => $composableBuilder(
    column: $table.ubicacion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observaciones => $composableBuilder(
    column: $table.observaciones,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BooksTableAnnotationComposer
    extends Composer<_$AppDatabase, $BooksTable> {
  $$BooksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get codigo =>
      $composableBuilder(column: $table.codigo, builder: (column) => column);

  GeneratedColumn<String> get titulo =>
      $composableBuilder(column: $table.titulo, builder: (column) => column);

  GeneratedColumn<String> get autor =>
      $composableBuilder(column: $table.autor, builder: (column) => column);

  GeneratedColumn<String> get editorial =>
      $composableBuilder(column: $table.editorial, builder: (column) => column);

  GeneratedColumn<int> get anio =>
      $composableBuilder(column: $table.anio, builder: (column) => column);

  GeneratedColumn<String> get ubicacion =>
      $composableBuilder(column: $table.ubicacion, builder: (column) => column);

  GeneratedColumn<String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumn<String> get observaciones => $composableBuilder(
    column: $table.observaciones,
    builder: (column) => column,
  );

  Expression<T> loansRefs<T extends Object>(
    Expression<T> Function($$LoansTableAnnotationComposer a) f,
  ) {
    final $$LoansTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.loans,
      getReferencedColumn: (t) => t.bookId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoansTableAnnotationComposer(
            $db: $db,
            $table: $db.loans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BooksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BooksTable,
          Book,
          $$BooksTableFilterComposer,
          $$BooksTableOrderingComposer,
          $$BooksTableAnnotationComposer,
          $$BooksTableCreateCompanionBuilder,
          $$BooksTableUpdateCompanionBuilder,
          (Book, $$BooksTableReferences),
          Book,
          PrefetchHooks Function({bool loansRefs})
        > {
  $$BooksTableTableManager(_$AppDatabase db, $BooksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BooksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BooksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BooksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> codigo = const Value.absent(),
                Value<String> titulo = const Value.absent(),
                Value<String?> autor = const Value.absent(),
                Value<String?> editorial = const Value.absent(),
                Value<int?> anio = const Value.absent(),
                Value<String?> ubicacion = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<String?> observaciones = const Value.absent(),
              }) => BooksCompanion(
                id: id,
                codigo: codigo,
                titulo: titulo,
                autor: autor,
                editorial: editorial,
                anio: anio,
                ubicacion: ubicacion,
                estado: estado,
                observaciones: observaciones,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String codigo,
                required String titulo,
                Value<String?> autor = const Value.absent(),
                Value<String?> editorial = const Value.absent(),
                Value<int?> anio = const Value.absent(),
                Value<String?> ubicacion = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<String?> observaciones = const Value.absent(),
              }) => BooksCompanion.insert(
                id: id,
                codigo: codigo,
                titulo: titulo,
                autor: autor,
                editorial: editorial,
                anio: anio,
                ubicacion: ubicacion,
                estado: estado,
                observaciones: observaciones,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$BooksTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({loansRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (loansRefs) db.loans],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (loansRefs)
                    await $_getPrefetchedData<Book, $BooksTable, Loan>(
                      currentTable: table,
                      referencedTable: $$BooksTableReferences._loansRefsTable(
                        db,
                      ),
                      managerFromTypedResult: (p0) =>
                          $$BooksTableReferences(db, table, p0).loansRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.bookId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$BooksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BooksTable,
      Book,
      $$BooksTableFilterComposer,
      $$BooksTableOrderingComposer,
      $$BooksTableAnnotationComposer,
      $$BooksTableCreateCompanionBuilder,
      $$BooksTableUpdateCompanionBuilder,
      (Book, $$BooksTableReferences),
      Book,
      PrefetchHooks Function({bool loansRefs})
    >;
typedef $$LoansTableCreateCompanionBuilder =
    LoansCompanion Function({
      Value<int> id,
      required int studentId,
      required int bookId,
      required DateTime fechaPrestamo,
      required DateTime fechaDevolucionPrevista,
      Value<DateTime?> fechaDevolucionReal,
      Value<double> multa,
      Value<String> estado,
    });
typedef $$LoansTableUpdateCompanionBuilder =
    LoansCompanion Function({
      Value<int> id,
      Value<int> studentId,
      Value<int> bookId,
      Value<DateTime> fechaPrestamo,
      Value<DateTime> fechaDevolucionPrevista,
      Value<DateTime?> fechaDevolucionReal,
      Value<double> multa,
      Value<String> estado,
    });

final class $$LoansTableReferences
    extends BaseReferences<_$AppDatabase, $LoansTable, Loan> {
  $$LoansTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $StudentsTable _studentIdTable(_$AppDatabase db) => db.students
      .createAlias($_aliasNameGenerator(db.loans.studentId, db.students.id));

  $$StudentsTableProcessedTableManager get studentId {
    final $_column = $_itemColumn<int>('student_id')!;

    final manager = $$StudentsTableTableManager(
      $_db,
      $_db.students,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_studentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $BooksTable _bookIdTable(_$AppDatabase db) =>
      db.books.createAlias($_aliasNameGenerator(db.loans.bookId, db.books.id));

  $$BooksTableProcessedTableManager get bookId {
    final $_column = $_itemColumn<int>('book_id')!;

    final manager = $$BooksTableTableManager(
      $_db,
      $_db.books,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_bookIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LoansTableFilterComposer extends Composer<_$AppDatabase, $LoansTable> {
  $$LoansTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaPrestamo => $composableBuilder(
    column: $table.fechaPrestamo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaDevolucionPrevista => $composableBuilder(
    column: $table.fechaDevolucionPrevista,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaDevolucionReal => $composableBuilder(
    column: $table.fechaDevolucionReal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get multa => $composableBuilder(
    column: $table.multa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnFilters(column),
  );

  $$StudentsTableFilterComposer get studentId {
    final $$StudentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.students,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableFilterComposer(
            $db: $db,
            $table: $db.students,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BooksTableFilterComposer get bookId {
    final $$BooksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bookId,
      referencedTable: $db.books,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BooksTableFilterComposer(
            $db: $db,
            $table: $db.books,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LoansTableOrderingComposer
    extends Composer<_$AppDatabase, $LoansTable> {
  $$LoansTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaPrestamo => $composableBuilder(
    column: $table.fechaPrestamo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaDevolucionPrevista => $composableBuilder(
    column: $table.fechaDevolucionPrevista,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaDevolucionReal => $composableBuilder(
    column: $table.fechaDevolucionReal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get multa => $composableBuilder(
    column: $table.multa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  $$StudentsTableOrderingComposer get studentId {
    final $$StudentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.students,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableOrderingComposer(
            $db: $db,
            $table: $db.students,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BooksTableOrderingComposer get bookId {
    final $$BooksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bookId,
      referencedTable: $db.books,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BooksTableOrderingComposer(
            $db: $db,
            $table: $db.books,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LoansTableAnnotationComposer
    extends Composer<_$AppDatabase, $LoansTable> {
  $$LoansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get fechaPrestamo => $composableBuilder(
    column: $table.fechaPrestamo,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fechaDevolucionPrevista => $composableBuilder(
    column: $table.fechaDevolucionPrevista,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fechaDevolucionReal => $composableBuilder(
    column: $table.fechaDevolucionReal,
    builder: (column) => column,
  );

  GeneratedColumn<double> get multa =>
      $composableBuilder(column: $table.multa, builder: (column) => column);

  GeneratedColumn<String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  $$StudentsTableAnnotationComposer get studentId {
    final $$StudentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.students,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableAnnotationComposer(
            $db: $db,
            $table: $db.students,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BooksTableAnnotationComposer get bookId {
    final $$BooksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bookId,
      referencedTable: $db.books,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BooksTableAnnotationComposer(
            $db: $db,
            $table: $db.books,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LoansTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LoansTable,
          Loan,
          $$LoansTableFilterComposer,
          $$LoansTableOrderingComposer,
          $$LoansTableAnnotationComposer,
          $$LoansTableCreateCompanionBuilder,
          $$LoansTableUpdateCompanionBuilder,
          (Loan, $$LoansTableReferences),
          Loan,
          PrefetchHooks Function({bool studentId, bool bookId})
        > {
  $$LoansTableTableManager(_$AppDatabase db, $LoansTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LoansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LoansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LoansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> studentId = const Value.absent(),
                Value<int> bookId = const Value.absent(),
                Value<DateTime> fechaPrestamo = const Value.absent(),
                Value<DateTime> fechaDevolucionPrevista = const Value.absent(),
                Value<DateTime?> fechaDevolucionReal = const Value.absent(),
                Value<double> multa = const Value.absent(),
                Value<String> estado = const Value.absent(),
              }) => LoansCompanion(
                id: id,
                studentId: studentId,
                bookId: bookId,
                fechaPrestamo: fechaPrestamo,
                fechaDevolucionPrevista: fechaDevolucionPrevista,
                fechaDevolucionReal: fechaDevolucionReal,
                multa: multa,
                estado: estado,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int studentId,
                required int bookId,
                required DateTime fechaPrestamo,
                required DateTime fechaDevolucionPrevista,
                Value<DateTime?> fechaDevolucionReal = const Value.absent(),
                Value<double> multa = const Value.absent(),
                Value<String> estado = const Value.absent(),
              }) => LoansCompanion.insert(
                id: id,
                studentId: studentId,
                bookId: bookId,
                fechaPrestamo: fechaPrestamo,
                fechaDevolucionPrevista: fechaDevolucionPrevista,
                fechaDevolucionReal: fechaDevolucionReal,
                multa: multa,
                estado: estado,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$LoansTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({studentId = false, bookId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (studentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.studentId,
                                referencedTable: $$LoansTableReferences
                                    ._studentIdTable(db),
                                referencedColumn: $$LoansTableReferences
                                    ._studentIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (bookId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.bookId,
                                referencedTable: $$LoansTableReferences
                                    ._bookIdTable(db),
                                referencedColumn: $$LoansTableReferences
                                    ._bookIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$LoansTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LoansTable,
      Loan,
      $$LoansTableFilterComposer,
      $$LoansTableOrderingComposer,
      $$LoansTableAnnotationComposer,
      $$LoansTableCreateCompanionBuilder,
      $$LoansTableUpdateCompanionBuilder,
      (Loan, $$LoansTableReferences),
      Loan,
      PrefetchHooks Function({bool studentId, bool bookId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$StudentsTableTableManager get students =>
      $$StudentsTableTableManager(_db, _db.students);
  $$BooksTableTableManager get books =>
      $$BooksTableTableManager(_db, _db.books);
  $$LoansTableTableManager get loans =>
      $$LoansTableTableManager(_db, _db.loans);
}
