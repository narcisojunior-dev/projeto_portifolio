import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class PortfolioPage extends StatelessWidget {
  final VoidCallback toggleTheme;
  final bool isDark;

  const PortfolioPage({super.key, required this.toggleTheme, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final projects = [
      {'title': 'Projeto site de corrida', 'icon': Icons.directions_run},
      {'title': 'Site Nutricionista', 'icon': Icons.restaurant_menu},
      {'title': 'Landing page turma', 'icon': Icons.group},
      {'title': 'Dashboard interativa', 'icon': Icons.dashboard},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Meu Portfólio'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: toggleTheme,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 80,
              backgroundImage: NetworkImage(
                'https://i.pinimg.com/originals/a4/81/21/a48121c049b9b6486683e1f716079c37.jpg',
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Narciso Junior',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'Desenvolvedor Flutter',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context).colorScheme.secondary,
                  ),
            ),
            const SizedBox(height: 32),
            ...projects.map((project) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: Icon(project['icon'] as IconData),
                    label: Text(project['title'] as String),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        vertical: 20,
                        horizontal: 16,
                      ),
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(FontAwesomeIcons.github, size: 32),
                  onPressed: () {},
                ),
                const SizedBox(width: 24),
                IconButton(
                  icon: const Icon(FontAwesomeIcons.instagram, size: 32),
                  onPressed: () {},
                ),
                const SizedBox(width: 24),
                IconButton(
                  icon: const Icon(FontAwesomeIcons.tiktok, size: 32),
                  onPressed: () {},
                ),
                const SizedBox(width: 24),
                IconButton(
                  icon: const Icon(FontAwesomeIcons.google, size: 32),
                  onPressed: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}