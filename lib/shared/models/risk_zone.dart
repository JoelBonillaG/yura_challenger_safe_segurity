import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

enum RiskLevel { high, medium, low }

class RiskZone {
  const RiskZone({
    required this.name,
    required this.level,
    required this.peakHours,
    required this.dangerReason,
    required this.recommendation,
    required this.coordinates,
    required this.radiusMeters,
  });

  final String name;
  final RiskLevel level;
  final String peakHours;
  final String dangerReason;
  final String recommendation;
  final LatLng coordinates;
  final double radiusMeters;

  String get levelLabel {
    switch (level) {
      case RiskLevel.high:
        return 'Riesgo alto';
      case RiskLevel.medium:
        return 'Riesgo medio';
      case RiskLevel.low:
        return 'Riesgo bajo';
    }
  }

  Color get levelColor {
    switch (level) {
      case RiskLevel.high:
        return const Color(0xFFE53935);
      case RiskLevel.medium:
        return const Color(0xFFFB8C00);
      case RiskLevel.low:
        return const Color(0xFF43A047);
    }
  }
}

