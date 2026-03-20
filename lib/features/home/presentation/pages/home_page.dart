import 'package:flutter/material.dart';

import 'package:security_yura_app/shared/widgets/app_info_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Inicio')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF0D1B2A), Color(0xFF1B263B)],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Panel de seguridad ciudadana',
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Monitorea zonas de riesgo, consulta recomendaciones y revisa novedades de prevencion.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: const Color(0xFFD6DEE8),
                  ),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: const [
                    _QuickStat(label: 'Zonas activas', value: '4'),
                    _QuickStat(label: 'Alerta mas alta', value: 'Alto'),
                    _QuickStat(label: 'Estado ciudad', value: 'Moderado'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const AppInfoCard(
            title: 'Consulta zonas de riesgo de manera visual',
            subtitle:
                'Explora el mapa con niveles de riesgo por color y detalle por horario.',
            icon: Icons.location_on_outlined,
          ),
          const SizedBox(height: 12),
          const AppInfoCard(
            title: 'Informate con noticias de concientizacion',
            subtitle:
                'Accede a contenidos educativos sobre prevencion y seguridad comunitaria.',
            icon: Icons.article_outlined,
          ),
          const SizedBox(height: 12),
          const AppInfoCard(
            title: 'Recomendaciones para decision segura',
            subtitle:
                'Revisa horarios de mayor incidencia y sugerencias para reducir exposicion.',
            icon: Icons.tips_and_updates_outlined,
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF4D9),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE3C569)),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.info_outline, color: Color(0xFF916400)),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'La informacion de zonas y noticias es de caracter demostrativo para presentacion y no sustituye reportes oficiales.',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickStat extends StatelessWidget {
  const _QuickStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        '$label: $value',
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}


