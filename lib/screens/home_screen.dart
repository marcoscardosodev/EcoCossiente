import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> fade;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    fade = CurvedAnimation(
      parent: controller,
      curve: Curves.easeIn,
    );

    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Widget itemAnimado({
    required Widget child,
    required double inicio,
  }) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final animation = CurvedAnimation(
          parent: controller,
          curve: Interval(
            inicio,
            1.0,
            curve: Curves.easeOutCubic,
          ),
        );

        return Opacity(
          opacity: animation.value,
          child: Transform.translate(
            offset: Offset(0, 35 * (1 - animation.value)),
            child: child,
          ),
        );
      },
    );
  }

  Widget cardMenu({
    required BuildContext context,
    required String titulo,
    required IconData icone,
    required String rota,
    required bool destaque,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, rota);
      },
      child: Container(
        height: 155,
        decoration: BoxDecoration(
          color: destaque ? const Color(0xFF2E7D32) : Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.18),
              blurRadius: 8,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icone,
              size: 52,
              color: destaque ? Colors.white : Colors.black87,
            ),
            const SizedBox(height: 16),
            Text(
              titulo,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                height: 1.1,
                fontWeight: FontWeight.w500,
                color: destaque ? Colors.white : const Color(0xFF2E7D32),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget botaoCreditos(BuildContext context) {
    return TextButton.icon(
      onPressed: () {
        Navigator.pushNamed(context, '/creditos');
      },
      icon: const Icon(
        Icons.people_outline,
        color: Colors.grey,
      ),
      label: const Text(
        "Créditos",
        style: TextStyle(
          fontSize: 16,
          color: Colors.grey,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FadeTransition(
        opacity: fade,
        child: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFFB8F0B8),
                Color(0xFFF7F8EF),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 18, 24, 20),
              child: Column(
                children: [
                  itemAnimado(
                    inicio: 0.0,
                    child: const Text(
                      "EcoConsciente",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                  ),

                  const SizedBox(height: 28),

                  itemAnimado(
                    inicio: 0.05,
                    child: Hero(
                      tag: "logo",
                      child: Image.asset(
                        "assets/images/logo.png",
                        height: 140,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  itemAnimado(
                    inicio: 0.12,
                    child: const Text(
                      "Preservar hoje para existir amanhã",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 19,
                        color: Colors.black87,
                      ),
                    ),
                  ),

                  const SizedBox(height: 6),

                  itemAnimado(
                    inicio: 0.18,
                    child: const Text(
                      "🌎",
                      style: TextStyle(fontSize: 24),
                    ),
                  ),

                  const SizedBox(height: 24),

                  Expanded(
                    child: GridView.count(
                      crossAxisCount: 2,
                      mainAxisSpacing: 18,
                      crossAxisSpacing: 18,
                      physics: const BouncingScrollPhysics(),
                      children: [
                        itemAnimado(
                          inicio: 0.25,
                          child: cardMenu(
                            context: context,
                            titulo: "Ecossistemas",
                            icone: Icons.landscape_outlined,
                            rota: '/ecossistemas',
                            destaque: false,
                          ),
                        ),
                        itemAnimado(
                          inicio: 0.32,
                          child: cardMenu(
                            context: context,
                            titulo: "Simular\nImpacto",
                            icone: Icons.warning_amber_rounded,
                            rota: '/simulador',
                            destaque: true,
                          ),
                        ),
                        itemAnimado(
                          inicio: 0.39,
                          child: cardMenu(
                            context: context,
                            titulo: "Aprender",
                            icone: Icons.menu_book_outlined,
                            rota: '/educativa',
                            destaque: false,
                          ),
                        ),
                        itemAnimado(
                          inicio: 0.46,
                          child: cardMenu(
                            context: context,
                            titulo: "Quiz",
                            icone: Icons.psychology_alt_outlined,
                            rota: '/quiz',
                            destaque: false,
                          ),
                        ),
                        itemAnimado(
                          inicio: 0.53,
                          child: cardMenu(
                            context: context,
                            titulo: "Animais\nem Extinção",
                            icone: Icons.pets,
                            rota: '/animais',
                            destaque: false,
                          ),
                        ),
                        itemAnimado(
                          inicio: 0.60,
                          child: cardMenu(
                            context: context,
                            titulo: "Plantas\nem Extinção",
                            icone: Icons.local_florist,
                            rota: '/plantas',
                            destaque: false,
                          ),
                        ),
                      ],
                    ),
                  ),

                  itemAnimado(
                    inicio: 0.70,
                    child: botaoCreditos(context),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}