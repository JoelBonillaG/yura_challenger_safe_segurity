import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import 'package:security_yura_app/features/map_demo/data/mock/mock_risk_zones.dart';
import 'package:security_yura_app/shared/models/risk_zone.dart';

class MapDemoPage extends StatefulWidget {
  const MapDemoPage({
    super.key,
    this.initialUserLocation,
    this.initialStatus,
  });

  final LatLng? initialUserLocation;
  final String? initialStatus;

  @override
  State<MapDemoPage> createState() => _MapDemoPageState();
}

class _MapDemoPageState extends State<MapDemoPage> {
  final MapController _mapController = MapController();
  static const LatLng _defaultCenter = LatLng(-16.3988, -71.5369);

  LatLng? _userLocation;
  bool _isLoadingLocation = false;
  String _locationStatus =
      'Tu ubicacion se usa solo de forma local para centrarte en el mapa.';

  @override
  void initState() {
    super.initState();
    _userLocation = widget.initialUserLocation;
    _locationStatus = widget.initialStatus ?? _locationStatus;
  }

  @override
  void didUpdateWidget(covariant MapDemoPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialUserLocation != oldWidget.initialUserLocation &&
        widget.initialUserLocation != null) {
      _userLocation = widget.initialUserLocation;
      _mapController.move(widget.initialUserLocation!, 14.2);
    }

    if (widget.initialStatus != oldWidget.initialStatus &&
        widget.initialStatus != null) {
      _locationStatus = widget.initialStatus!;
    }
  }

  Future<void> _loadUserLocation() async {
    setState(() => _isLoadingLocation = true);

    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() {
          _locationStatus =
              'Activa el GPS para mostrar tu posicion en el mapa real.';
        });
        return;
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        setState(() {
          _locationStatus =
              'No se otorgo permiso de ubicacion. Se muestra el mapa con zonas mock.';
        });
        return;
      }

      final pos = await Geolocator.getCurrentPosition();
      final userLatLng = LatLng(pos.latitude, pos.longitude);

      if (!mounted) {
        return;
      }

      setState(() {
        _userLocation = userLatLng;
        _locationStatus = 'Ubicacion detectada correctamente.';
      });

      _mapController.move(userLatLng, 14.2);
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() {
        _locationStatus =
            'No fue posible obtener la ubicacion en este entorno. El mapa sigue operativo.';
      });
    } finally {
      if (mounted) {
        setState(() => _isLoadingLocation = false);
      }
    }
  }

  void _focusOnZone(RiskZone zone) {
    _mapController.move(zone.coordinates, 15.3);
    _showZoneDetails(context, zone);
  }

  Future<void> _goToCurrentLocation() async {
    if (_userLocation != null) {
      _mapController.move(_userLocation!, 14.8);
      return;
    }

    await _loadUserLocation();
  }

  @override
  Widget build(BuildContext context) {
    final center = _userLocation ?? _defaultCenter;

    return Scaffold(
      appBar: AppBar(title: const Text('Mapa real - OSM')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _isLoadingLocation ? null : _goToCurrentLocation,
        icon: const Icon(Icons.my_location),
        label: const Text('Mi ubicacion'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F0FE),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'Mapa real con OpenStreetMap (sin API key). $_locationStatus\n\nToca un marcador para ver por que la zona es sensible.',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: FlutterMap(
                  mapController: _mapController,
                  options: MapOptions(
                    initialCenter: center,
                    initialZoom: 13.6,
                    minZoom: 5,
                    maxZoom: 18,
                  ),
                  children: [
                    TileLayer(
                      urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'security_yura_app',
                    ),
                    MarkerLayer(
                      markers: [
                        ...mockRiskZones.map((zone) {
                          return Marker(
                            point: zone.coordinates,
                            width: 58,
                            height: 58,
                            child: GestureDetector(
                              onTap: () => _focusOnZone(zone),
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: zone.levelColor.withValues(alpha: 0.35),
                                  border: Border.all(color: zone.levelColor, width: 2),
                                ),
                                alignment: Alignment.center,
                                child: Icon(
                                  Icons.warning_amber_rounded,
                                  color: zone.levelColor,
                                ),
                              ),
                            ),
                          );
                        }),
                        if (_userLocation != null)
                          Marker(
                            point: _userLocation!,
                            width: 62,
                            height: 62,
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: const Color(0xFF1976D2).withValues(alpha: 0.20),
                                border: Border.all(
                                  color: const Color(0xFF1976D2),
                                  width: 2,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: const Stack(
                                alignment: Alignment.center,
                                children: [
                                  Icon(
                                    Icons.circle,
                                    size: 30,
                                    color: Colors.white,
                                  ),
                                  Icon(
                                    Icons.accessibility_new_rounded,
                                    color: Color(0xFF1976D2),
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: const [
                _LegendChip(color: Color(0xFFE53935), label: 'Rojo = Riesgo alto'),
                _LegendChip(color: Color(0xFFFB8C00), label: 'Naranja = Riesgo medio'),
                _LegendChip(color: Color(0xFF43A047), label: 'Verde = Riesgo bajo'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _LegendChip extends StatelessWidget {
  const _LegendChip({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFD6DBE3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(radius: 6, backgroundColor: color),
          const SizedBox(width: 8),
          Text(label),
        ],
      ),
    );
  }
}

void _showZoneDetails(BuildContext context, RiskZone zone) {
  showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (context) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              zone.name,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            _DetailLine(label: 'Nivel de riesgo', value: zone.levelLabel),
            _DetailLine(label: 'Mayor incidencia', value: zone.peakHours),
            const SizedBox(height: 6),
            Text(
              'Por que es zona de riesgo: ${zone.dangerReason}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Recomendacion: ${zone.recommendation}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),
            const Text(
              'Nota: zona de caracter demostrativo, no oficial.',
              style: TextStyle(color: Color(0xFF6C7684)),
            ),
          ],
        ),
      );
    },
  );
}

class _DetailLine extends StatelessWidget {
  const _DetailLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text.rich(
        TextSpan(
          text: '$label: ',
          style: const TextStyle(fontWeight: FontWeight.w700),
          children: [TextSpan(text: value, style: const TextStyle(fontWeight: FontWeight.w400))],
        ),
      ),
    );
  }
}




