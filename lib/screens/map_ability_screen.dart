import 'package:flutter/material.dart';
import '../data/lineups_data.dart';
import '../models/agent.dart';
import '../models/ability.dart';
import '../models/lineup.dart';
import '../models/valorant_map.dart';
import 'lineup_detail_screen.dart';

class MapAbilityScreen extends StatefulWidget {
  final Agent agent;
  final ValorantMap map;
  final List<Ability> abilities;

  const MapAbilityScreen({
    super.key,
    required this.agent,
    required this.map,
    required this.abilities,
  });

  @override
  State<MapAbilityScreen> createState() => _MapAbilityScreenState();
}

class _MapAbilityScreenState extends State<MapAbilityScreen> {
  Ability? _selectedAbility;

  @override
  Widget build(BuildContext context) {
    final lineups = _selectedAbility != null
        ? getLineupsForAgentMapAbility(widget.agent.id, widget.map.id, _selectedAbility!.id)
        : <Lineup>[];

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
              Row(
                children: [
                  IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
                  Text('${widget.agent.name} — ${widget.map.name}', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700)),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text('ВЫБЕРИ СПОСОБНОСТЬ', style: TextStyle(color: Colors.grey.shade500, fontSize: 11, letterSpacing: 2)),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 56,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: widget.abilities.map((a) {
                    final selected = _selectedAbility?.id == a.id;
                    return GestureDetector(
                      onTap: () => setState(() { _selectedAbility = a; }),
                      child: Container(
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          color: selected ? Colors.red.shade600 : const Color(0xFF1E2A3A),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: selected ? Colors.red.shade400 : Colors.white10),
                        ),
                        child: Row(
                          children: [
                            Text(a.name[0], style: TextStyle(color: selected ? Colors.white : Colors.red.shade300, fontWeight: FontWeight.bold)),
                            const SizedBox(width: 8),
                            Text(a.name, style: TextStyle(color: selected ? Colors.white : Colors.grey.shade300, fontWeight: FontWeight.w600, fontSize: 13)),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              if (_selectedAbility != null) ...[
                const SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text('${lineups.length} лайнапов найдено', style: TextStyle(color: Colors.grey.shade600, fontSize: 11)),
                ),
              ],
              const SizedBox(height: 8),
              Expanded(
                child: _selectedAbility == null
                    ? Center(child: Text('Выбери способность выше', style: TextStyle(color: Colors.grey.shade600, fontSize: 14)))
                    : lineups.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.map_outlined, size: 48, color: Colors.grey.shade700),
                            const SizedBox(height: 8),
                            Text('Нет лайнапов для этой связки', style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        itemCount: lineups.length,
                        itemBuilder: (context, index) {
                          final lineup = lineups[index];
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(
                                builder: (_) => LineupDetailScreen(lineup: lineup, map: widget.map),
                              ));
                            },
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 10),
                              decoration: BoxDecoration(
                                color: const Color(0xFF1E2A3A),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.red.shade900.withAlpha(80)),
                              ),
                              child: Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(14),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(lineup.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14)),
                                              const SizedBox(height: 4),
                                              Text(lineup.description, style: TextStyle(color: Colors.grey.shade400, fontSize: 12)),
                                            ],
                                          ),
                                        ),
                                        Icon(Icons.chevron_right, color: Colors.grey.shade600),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    height: 140,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFF0F1923),
                                      borderRadius: BorderRadius.vertical(bottom: Radius.circular(12)),
                                    ),
                                    child: ClipRRect(
                                      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(12)),
                                      child: widget.map.imageAsset.isNotEmpty
                                          ? Image.asset(widget.map.imageAsset, fit: BoxFit.cover, errorBuilder: (_, __, ___) => _MapPlaceholder(name: widget.map.name))
                                          : _MapPlaceholder(name: widget.map.name),
                                    ),
                                  ),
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

class _MapPlaceholder extends StatelessWidget {
  final String name;
  const _MapPlaceholder({required this.name});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.map_outlined, size: 32, color: Colors.grey.shade700),
          const SizedBox(height: 4),
          Text(name, style: TextStyle(color: Colors.grey.shade700, fontSize: 11)),
        ],
      ),
    );
  }
}
