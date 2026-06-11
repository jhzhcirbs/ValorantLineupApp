import 'package:flutter/material.dart';
import '../models/lineup.dart';
import '../models/valorant_map.dart';

class LineupDetailScreen extends StatelessWidget {
  final Lineup lineup;
  final ValorantMap map;

  const LineupDetailScreen({super.key, required this.lineup, required this.map});

  @override
  Widget build(BuildContext context) {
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
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(lineup.name, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
                        Text(map.name, style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
                      ],
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(lineup.description, style: TextStyle(color: Colors.grey.shade400, fontSize: 13)),
              ),
              const SizedBox(height: 16),
              // Mini map
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: SizedBox(
                  height: 180,
                  child: Container(
                    width: double.infinity, height: 180,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0a1420),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white10),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: map.imageAsset.isNotEmpty
                        ? Image.asset(map.imageAsset, fit: BoxFit.cover, errorBuilder: (_, __, ___) => _DetailMapPlaceholder(map: map))
                        : _DetailMapPlaceholder(map: map),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text('ИНСТРУКЦИЯ', style: TextStyle(color: Colors.grey.shade500, fontSize: 11, letterSpacing: 2)),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: lineup.steps.length,
                  itemBuilder: (context, index) {
                    final step = lineup.steps[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E2A3A),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.white10),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 28, height: 28,
                            decoration: BoxDecoration(color: Colors.red.shade600, borderRadius: BorderRadius.circular(14)),
                            child: Center(child: Text('${index + 1}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13))),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(step.instruction, style: const TextStyle(color: Colors.white, fontSize: 14, height: 1.4)),
                                if (step.screenshotAsset != null) ...[
                                  const SizedBox(height: 8),
                                  Container(
                                    height: 180,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF0F1923),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Center(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(Icons.image_outlined, color: Colors.grey.shade700, size: 32),
                                          const SizedBox(height: 4),
                                          Text('screenshot', style: TextStyle(color: Colors.grey.shade700, fontSize: 11)),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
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

class _DetailMapPlaceholder extends StatelessWidget {
  final dynamic map;
  const _DetailMapPlaceholder({required this.map});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.map_outlined, size: 40, color: Colors.grey.shade800),
          const SizedBox(height: 4),
          Text(map.name, style: TextStyle(color: Colors.grey.shade700, fontSize: 12)),
        ],
      ),
    );
  }
}
