import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:biblioteca_jp/presentation/screens/home_screen.dart';
import 'package:biblioteca_jp/presentation/screens/students_screen.dart'; 
import 'package:biblioteca_jp/presentation/screens/books_screen.dart';
import 'package:biblioteca_jp/presentation/screens/new_loan_screen.dart';

class AppRouter {
  
  // Objeto GoRouter
  static final GoRouter router = GoRouter(
    
    // Ruta inicial de la app
    initialLocation: '/',
    
    // Lista de rutas
    routes: [
      
      // Ruta: / (HomeScreen)
      GoRoute(
        path: '/',
        builder: (BuildContext context, GoRouterState state) {
          return const HomeScreen();
        },
      ),
      
      // Ruta para '/students'
      GoRoute(
        path: '/students',
        builder: (BuildContext context, GoRouterState state) {
          return const StudentsScreen();
        },
      ),
      
      // Ruta para '/books'
      GoRoute(
        path: '/books',
        builder: (BuildContext context, GoRouterState state) {
          return const BooksScreen();
        },
      ),

      // Ruta para '/new-loan'
      GoRoute(
        path: '/new-loan',
        builder: (BuildContext context, GoRouterState state) {
          return const NewLoanScreen();
        },
      ),
      
    ],
  );
}