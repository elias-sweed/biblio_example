import 'package:flutter/material.dart';
import 'package:biblioteca_jp/config/app_router.dart';
import 'package:provider/provider.dart'; 
import 'package:biblioteca_jp/data/database.dart'; 
import 'package:biblioteca_jp/data/dao/student_dao.dart';
import 'package:biblioteca_jp/data/dao/book_dao.dart';
import 'package:biblioteca_jp/data/dao/loan_dao.dart';

void main() async { // Convertir main a async
  
  // Asegurar que los bindings estén listos
  WidgetsFlutterBinding.ensureInitialized(); 

  // Inicializar la base de datos UNA SOLA VEZ
  final db = AppDatabase();

  // Envolver la App con MultiProvider
  runApp(
    MultiProvider(
      providers: [
        // Proveedor para la BD completa
        Provider<AppDatabase>(
          create: (_) => db,
          // Cierra la BD de forma segura al cerrar la app
          dispose: (_, db) => db.close(), 
        ),
        
        // Proveedores para los DAOs 
        Provider<StudentsDao>(
          create: (_) => db.studentsDao,
        ),
        Provider<BooksDao>(
          create: (_) => db.booksDao,
        ),
        Provider<LoansDao>(
          create: (_) => db.loansDao,
        ),
      ],
      child: const BibliotecaApp(),
    ),
  );
}

class BibliotecaApp extends StatelessWidget {
  const BibliotecaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Biblioteca Escolar',
      debugShowCheckedModeBanner: false,
      
      theme: ThemeData(
        brightness: Brightness.dark,
        fontFamily: 'Inter',
        useMaterial3: true,
        
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFFC107),
          brightness: Brightness.dark,
          primary: const Color(0xFFFFC107),
          primaryContainer: const Color(0xFFFFB300),
          secondary: const Color(0xFF64FFDA),
          surface: const Color(0xFF1E1E1E),
          surfaceContainerHighest: const Color(0xFF2A2A2A),
          onPrimary: const Color(0xFF000000),
          onSurface: const Color(0xFFE5E5E5),
        ),
        
        scaffoldBackgroundColor: const Color(0xFF121212),
        
        appBarTheme: AppBarTheme(
          backgroundColor: const Color(0xFF1E1E1E).withValues(alpha: 0.95),
          elevation: 0,
          centerTitle: true,
          surfaceTintColor: Colors.transparent,
          shadowColor: Colors.black.withValues(alpha: 0.3),
          titleTextStyle: const TextStyle(
            fontSize: 22.0,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
            color: Color(0xFFE5E5E5),
          ),
        ),
        
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            fontSize: 32.0,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
            height: 1.2,
            color: Color(0xFFFFFFFF),
          ),
          headlineMedium: TextStyle(
            fontSize: 28.0,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
            height: 1.3,
            color: Color(0xFFE5E5E5),
          ),
          headlineSmall: TextStyle(
            fontSize: 24.0,
            fontWeight: FontWeight.w600,
            letterSpacing: 0,
            height: 1.3,
            color: Color(0xFFE5E5E5),
          ),
          titleLarge: TextStyle(
            fontSize: 22.0,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.15,
            height: 1.4,
            color: Color(0xFFE5E5E5),
          ),
          titleMedium: TextStyle(
            fontSize: 18.0,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.15,
            height: 1.4,
            color: Color(0xFFE5E5E5),
          ),
          bodyLarge: TextStyle(
            fontSize: 17.0,
            fontWeight: FontWeight.w400,
            letterSpacing: 0.25,
            height: 1.5,
            color: Color(0xFFCCCCCC),
          ),
          bodyMedium: TextStyle(
            fontSize: 15.0,
            fontWeight: FontWeight.w400,
            letterSpacing: 0.25,
            height: 1.5,
            color: Color(0xFFB3B3B3),
          ),
          labelLarge: TextStyle(
            fontSize: 16.0,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
            color: Color(0xFFE5E5E5),
          ),
        ),
        
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFFFFC107),
            foregroundColor: const Color(0xFF000000),
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 18),
            elevation: 0,
            shadowColor: const Color(0xFFFFC107).withValues(alpha: 0.4),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.0),
            ),
            textStyle: const TextStyle(
              fontSize: 16.0,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
            ),
          ).copyWith(
            overlayColor: WidgetStateProperty.resolveWith<Color?>(
              (Set<WidgetState> states) {
                if (states.contains(WidgetState.hovered)) {
                  return Colors.white.withValues(alpha: 0.1);
                }
                if (states.contains(WidgetState.pressed)) {
                  return Colors.white.withValues(alpha: 0.2);
                }
                return null;
              },
            ),
            elevation: WidgetStateProperty.resolveWith<double>(
              (Set<WidgetState> states) {
                if (states.contains(WidgetState.pressed)) return 8;
                if (states.contains(WidgetState.hovered)) return 6;
                return 4;
              },
            ),
          ),
        ),
        
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xFFFFC107),
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 18),
            side: const BorderSide(
              color: Color(0xFFFFC107),
              width: 2.0,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.0),
            ),
            textStyle: const TextStyle(
              fontSize: 16.0,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.8,
            ),
          ),
        ),
        
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: const Color(0xFFFFC107),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            textStyle: const TextStyle(
              fontSize: 15.0,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
        ),
        
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF2A2A2A),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 20,
          ),
          labelStyle: const TextStyle(
            fontSize: 15.0,
            fontWeight: FontWeight.w500,
            color: Color(0xFF999999),
            letterSpacing: 0.3,
          ),
          floatingLabelStyle: const TextStyle(
            fontSize: 14.0,
            fontWeight: FontWeight.w600,
            color: Color(0xFFFFC107),
            letterSpacing: 0.5,
          ),
          hintStyle: TextStyle(
            fontSize: 15.0,
            color: Colors.grey.shade600,
            letterSpacing: 0.3,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.0),
            borderSide: const BorderSide(
              color: Color(0xFF3A3A3A),
              width: 1.5,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.0),
            borderSide: const BorderSide(
              color: Color(0xFF3A3A3A),
              width: 1.5,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.0),
            borderSide: const BorderSide(
              color: Color(0xFFFFC107),
              width: 2.5,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.0),
            borderSide: const BorderSide(
              color: Color(0xFFCF6679),
              width: 1.5,
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.0),
            borderSide: const BorderSide(
              color: Color(0xFFCF6679),
              width: 2.5,
            ),
          ),
        ),
        
        cardTheme: CardThemeData(
          color: const Color(0xFF1E1E1E),
          elevation: 0,
          shadowColor: Colors.black.withValues(alpha: 0.3),
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            side: BorderSide(
              color: const Color(0xFF3A3A3A).withValues(alpha: 0.5),
              width: 1.0,
            ),
            borderRadius: BorderRadius.circular(20.0),
          ),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
        
        dividerTheme: DividerThemeData(
          color: const Color(0xFF3A3A3A).withValues(alpha: 0.5),
          thickness: 1.0,
          space: 24,
        ),
        
        chipTheme: ChipThemeData(
          backgroundColor: const Color(0xFF2A2A2A),
          selectedColor: const Color(0xFFFFC107).withValues(alpha: 0.2),
          labelStyle: const TextStyle(
            fontSize: 14.0,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
        ),
        
        iconButtonTheme: IconButtonThemeData(
          style: IconButton.styleFrom(
            foregroundColor: const Color(0xFFE5E5E5),
            backgroundColor: const Color(0xFF2A2A2A),
            padding: const EdgeInsets.all(12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
          ),
        ),
        
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFFFFC107),
          foregroundColor: Color(0xFF000000),
          elevation: 6,
          highlightElevation: 12,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(20.0)),
          ),
        ),
        
        dialogTheme: DialogThemeData(
          backgroundColor: const Color(0xFF1E1E1E),
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24.0),
            side: BorderSide(
              color: const Color(0xFF3A3A3A).withValues(alpha: 0.5),
              width: 1.0,
            ),
          ),
        ),
        
        snackBarTheme: SnackBarThemeData(
          backgroundColor: const Color(0xFF2A2A2A),
          contentTextStyle: const TextStyle(
            fontSize: 15.0,
            fontWeight: FontWeight.w500,
            color: Color(0xFFE5E5E5),
          ),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          elevation: 6,
        ),
        
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: CupertinoPageTransitionsBuilder(),
            TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          },
        ),
      ),
      routerConfig: AppRouter.router, 
    );
  }
}