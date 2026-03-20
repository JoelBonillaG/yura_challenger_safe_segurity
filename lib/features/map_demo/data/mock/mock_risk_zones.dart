import 'package:latlong2/latlong.dart';
import 'package:security_yura_app/shared/models/risk_zone.dart';

// Datos demostrativos para exposición; no representan información oficial.
const List<RiskZone> mockRiskZones = [
  RiskZone(
    name: 'Centro Historico',
    level: RiskLevel.high,
    peakHours: '20:00 a 23:00',
    dangerReason:
        'Presenta alta concentracion peatonal nocturna, calles estrechas y menor visibilidad en tramos secundarios.',
    recommendation:
        'Mantente alerta y evita transitar solo durante este horario.',
    coordinates: LatLng(-16.3988, -71.5369),
    radiusMeters: 300,
  ),
  RiskZone(
    name: 'Terminal Norte',
    level: RiskLevel.medium,
    peakHours: '19:00 a 22:00',
    dangerReason:
        'Flujo variable de personas y puntos de espera con iluminacion irregular en horarios de salida.',
    recommendation: 'Prioriza rutas principales iluminadas y con afluencia.',
    coordinates: LatLng(-16.3939, -71.5308),
    radiusMeters: 260,
  ),
  RiskZone(
    name: 'Parque Central',
    level: RiskLevel.low,
    peakHours: '06:00 a 09:00',
    dangerReason:
        'Riesgo bajo, pero con momentos de baja vigilancia en zonas de poca circulacion alrededor del perimetro.',
    recommendation:
        'Zona de riesgo bajo en este horario, manteniendo precaucion basica.',
    coordinates: LatLng(-16.4049, -71.5338),
    radiusMeters: 220,
  ),
  RiskZone(
    name: 'Avenida Comercial',
    level: RiskLevel.medium,
    peakHours: '17:00 a 20:00',
    dangerReason:
        'Alta distraccion por comercio y transito mixto, con reportes de incidentes oportunistas al cierre.',
    recommendation:
        'Evita distraerte con el celular y coordina puntos seguros de encuentro.',
    coordinates: LatLng(-16.4018, -71.5271),
    radiusMeters: 250,
  ),
];


