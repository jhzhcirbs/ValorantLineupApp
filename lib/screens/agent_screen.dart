import 'package:flutter/material.dart';
import '../data/agents_data.dart';
import '../data/maps_data.dart';
import '../models/agent.dart';
import '../models/ability.dart';
import 'map_ability_screen.dart';

class AgentScreen extends StatelessWidget {
  final Agent agent;

  const AgentScreen({super.key, required this.agent});

  @override
  Widget build(BuildContext context) {
    final abilities = abilitiesByAgent[agent.id] ?? [];

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0F1923), Color(0xFF1A2332), Color(0xFF0F1923)],
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(agent.name, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: Colors.white)),
                    const SizedBox(height: 4),
                    Text(agent.role.toUpperCase(), style: TextStyle(color: Colors.red.shade400, fontSize: 12, letterSpacing: 2)),
                    const SizedBox(height: 8),
                    Text(agent.description, style: TextStyle(color: Colors.grey.shade400, fontSize: 13)),
                    const SizedBox(height: 20),
                    Text('СПОСОБНОСТИ', style: TextStyle(color: Colors.grey.shade500, fontSize: 11, letterSpacing: 2)),
                    const SizedBox(height: 12),
                    ...abilities.map((a) => _AbilityCard(ability: a)),
                    const SizedBox(height: 24),
                    Text('ВЫБЕРИ КАРТУ', style: TextStyle(color: Colors.grey.shade500, fontSize: 11, letterSpacing: 2)),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: allMaps.length,
                  itemBuilder: (context, index) {
                    final map = allMaps[index];
                    return GestureDetector(
                      onTap: () {
                        if (abilities.isEmpty) return;
                        Navigator.push(context, MaterialPageRoute(
                          builder: (_) => MapAbilityScreen(agent: agent, map: map, abilities: abilities),
                        ));
                      },
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E2A3A),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.white10),
                        ),
                        child: Row(
                          children: [
                            Container(width: 8, height: 8, decoration: BoxDecoration(color: Colors.red.shade500, borderRadius: BorderRadius.circular(4))),
                            const SizedBox(width: 12),
                            Text(map.name, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500)),
                            const Spacer(),
                            Icon(Icons.chevron_right, color: Colors.grey.shade600),
                          ],
                        ),
                      ),
                    );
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

class _AbilityCard extends StatelessWidget {
  final Ability ability;

  const _AbilityCard({required this.ability});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E2A3A),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(color: Colors.red.shade900.withAlpha(80), borderRadius: BorderRadius.circular(8)),
            child: ability.iconAsset.isNotEmpty
                ? ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.asset(ability.iconAsset, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Center(child: Text(ability.name[0], style: TextStyle(color: Colors.red.shade300, fontWeight: FontWeight.bold)))))
                : Center(child: Text(ability.name[0], style: TextStyle(color: Colors.red.shade300, fontWeight: FontWeight.bold))),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(ability.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600))),
        ],
      ),
    );
  }
}
