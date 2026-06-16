import 'package:flutter/material.dart';
import '../data/agents_data.dart';
import '../models/agent.dart';
import 'agent_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? [const Color(0xFF0F1923), const Color(0xFF1A2332), const Color(0xFF0F1923)]
                : [const Color(0xFFF5F5F5), const Color(0xFFFFFFFF), const Color(0xFFF5F5F5)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 40),
              Text(
                'VALORANT LINEUPS',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                  color: isDark ? Colors.red.shade500 : Colors.red.shade700,
                  letterSpacing: 4,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Выбери агента',
                style: TextStyle(color: isDark ? Colors.grey.shade400 : Colors.grey.shade600, fontSize: 14),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    childAspectRatio: 0.85,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: allAgents.length,
                  itemBuilder: (context, index) {
                    return _AgentCard(agent: allAgents[index], isDark: isDark);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AgentCard extends StatelessWidget {
  final Agent agent;
  final bool isDark;

  const _AgentCard({required this.agent, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final roleColors = {
      'Duelist': Colors.red.shade600,
      'Initiator': Colors.green.shade600,
      'Controller': Colors.blue.shade600,
      'Sentinel': Colors.yellow.shade700,
    };

    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AgentScreen(agent: agent))),
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1A2332) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDark
                ? Colors.red.shade900.withAlpha(80)
                : Colors.red.shade200.withAlpha(120),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 60, height: 60,
              decoration: BoxDecoration(
                color: (roleColors[agent.role] ?? Colors.grey.shade800).withAlpha(40),
                borderRadius: BorderRadius.circular(30),
              ),
              clipBehavior: Clip.antiAlias,
              child: Image.asset(
                agent.iconAsset,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Center(
                  child: Text(
                    agent.name[0],
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: roleColors[agent.role] ?? Colors.white),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(agent.name, style: TextStyle(
              color: isDark ? Colors.white : Colors.black87,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            )),
            Text(agent.role, style: TextStyle(
              color: isDark ? Colors.grey.shade500 : Colors.grey.shade600,
              fontSize: 11,
            )),
          ],
        ),
      ),
    );
  }
}
