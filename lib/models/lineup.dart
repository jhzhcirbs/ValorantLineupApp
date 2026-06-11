import 'lineup_step.dart';

class LineupPoint {
  final double x;
  final double y;
  final String label;

  const LineupPoint({
    required this.x,
    required this.y,
    required this.label,
  });
}

class Lineup {
  final String id;
  final String agentId;
  final String abilityId;
  final String mapId;
  final String name;
  final String description;
  final LineupPoint fromPoint;
  final LineupPoint toPoint;
  final List<LineupStep> steps;

  const Lineup({
    required this.id,
    required this.agentId,
    required this.abilityId,
    required this.mapId,
    required this.name,
    required this.description,
    required this.fromPoint,
    required this.toPoint,
    required this.steps,
  });
}
