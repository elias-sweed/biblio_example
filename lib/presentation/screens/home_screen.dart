import 'package:flutter/material.dart';
import 'package:biblioteca_jp/presentation/widgets/menu_button.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    );
    
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isWideScreen = size.width > 1200;
    
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0A0A0A),
              Color(0xFF1A1A1A),
              Color(0xFF0F0F0F),
            ],
            stops: [0.0, 0.5, 1.0],
          ),
        ),
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverAppBar(
                expandedHeight: isWideScreen ? 280 : 220,
                floating: false,
                pinned: true,
                stretch: true,
                backgroundColor: Colors.transparent,
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          gradient: RadialGradient(
                            center: Alignment.topRight,
                            radius: 1.5,
                            colors: [
                              const Color(0xFFFFC107).withValues(alpha: 0.08),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: isWideScreen ? 80 : 24,
                        right: isWideScreen ? 80 : 24,
                        bottom: 40,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFC107).withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: const Color(0xFFFFC107).withValues(alpha: 0.3),
                                  width: 1,
                                ),
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.auto_stories_rounded,
                                    color: Color(0xFFFFC107),
                                    size: 18,
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    'Sistema de Gestión',
                                    style: TextStyle(
                                      color: Color(0xFFFFC107),
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 20),
                            ShaderMask(
                              shaderCallback: (bounds) => LinearGradient(
                                colors: [
                                  Colors.white,
                                  Colors.white.withValues(alpha: 0.9),
                                ],
                              ).createShader(bounds),
                              child: Text(
                                'Biblioteca Escolar',
                                style: TextStyle(
                                  fontSize: isWideScreen ? 48 : 36,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: -1,
                                  height: 1.1,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Gestiona préstamos, devoluciones y catálogo',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: Colors.white.withValues(alpha: 0.6),
                                letterSpacing: 0.3,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  isWideScreen ? 80 : 24,
                  40,
                  isWideScreen ? 80 : 24,
                  40,
                ),
                sliver: SliverToBoxAdapter(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final crossAxisCount = constraints.maxWidth > 1200 ? 3 : 
                                            constraints.maxWidth > 800 ? 2 : 1;
                      final itemWidth = (constraints.maxWidth - (crossAxisCount - 1) * 24) / crossAxisCount;
                      
                      return Wrap(
                        spacing: 24,
                        runSpacing: 24,
                        children: [
                          AnimatedMenuItem(
                            delay: 100,
                            child: SizedBox(
                              width: itemWidth,
                              height: 180,
                              child: PremiumMenuCard(
                                label: 'Préstamos',
                                subtitle: 'Registrar nuevos préstamos',
                                icon: Icons.book_outlined,
                                gradientColors: const [Color(0xFFFFC107), Color(0xFFFFB300)],
                                onPressed: () {},
                              ),
                            ),
                          ),
                          AnimatedMenuItem(
                            delay: 200,
                            child: SizedBox(
                              width: itemWidth,
                              height: 180,
                              child: PremiumMenuCard(
                                label: 'Devoluciones',
                                subtitle: 'Procesar devoluciones',
                                icon: Icons.assignment_return_outlined,
                                gradientColors: const [Color(0xFF64FFDA), Color(0xFF00BFA5)],
                                onPressed: () => context.push('/new-loan'),
                              ),
                            ),
                          ),
                          AnimatedMenuItem(
                            delay: 300,
                            child: SizedBox(
                              width: itemWidth,
                              height: 180,
                              child: PremiumMenuCard(
                                label: 'Catálogo',
                                subtitle: 'Buscar y gestionar libros',
                                icon: Icons.library_books_outlined,
                                gradientColors: const [Color(0xFF9C27B0), Color(0xFF7B1FA2)],
                                onPressed: () => context.push('/books'),
                              ),
                            ),
                          ),
                          AnimatedMenuItem(
                            delay: 400,
                            child: SizedBox(
                              width: itemWidth,
                              height: 180,
                              child: PremiumMenuCard(
                                label: 'Estudiantes',
                                subtitle: 'Administrar usuarios',
                                icon: Icons.people_outline,
                                gradientColors: const [Color(0xFF2196F3), Color(0xFF1976D2)],
                                onPressed: () => context.push('/students'),
                              ),
                            ),
                          ),
                          AnimatedMenuItem(
                            delay: 500,
                            child: SizedBox(
                              width: itemWidth,
                              height: 180,
                              child: PremiumMenuCard(
                                label: 'Reportes',
                                subtitle: 'Estadísticas y análisis',
                                icon: Icons.bar_chart_outlined,
                                gradientColors: const [Color(0xFFFF5722), Color(0xFFE64A19)],
                                onPressed: () {},
                              ),
                            ),
                          ),
                          AnimatedMenuItem(
                            delay: 600,
                            child: SizedBox(
                              width: itemWidth,
                              height: 180,
                              child: PremiumMenuCard(
                                label: 'Configuración',
                                subtitle: 'Ajustes del sistema',
                                icon: Icons.settings_outlined,
                                gradientColors: const [Color(0xFF607D8B), Color(0xFF455A64)],
                                onPressed: () {},
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
              
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    isWideScreen ? 80 : 24,
                    20,
                    isWideScreen ? 80 : 24,
                    60,
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A1A1A).withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: const Color(0xFFFFFFFF).withValues(alpha: 0.05),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFC107).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.info_outline,
                            color: Color(0xFFFFC107),
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Sistema Bibliotecario v1.0',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white.withValues(alpha: 0.9),
                                  letterSpacing: 0.3,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Desarrollado para Institución Educativa JP',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.white.withValues(alpha: 0.5),
                                  letterSpacing: 0.2,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}