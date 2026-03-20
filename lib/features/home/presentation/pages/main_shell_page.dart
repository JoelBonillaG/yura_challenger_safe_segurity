import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import 'package:security_yura_app/features/home/presentation/pages/home_page.dart';
import 'package:security_yura_app/features/map_demo/presentation/pages/map_demo_page.dart';
import 'package:security_yura_app/features/news/presentation/pages/news_page.dart';

class MainShellPage extends StatefulWidget {
  const MainShellPage({super.key});

  @override
  State<MainShellPage> createState() => _MainShellPageState();
}

class _MainShellPageState extends State<MainShellPage> {
  int _currentIndex = 0;
  LatLng? _userLocation;
  String _mapStatusMessage =
      'Tu ubicacion te ayudara a ver tu posicion dentro del mapa.';
  bool _isResolvingMapAccess = false;

  List<Widget> get _pages => [
        const HomePage(),
        MapDemoPage(
          initialUserLocation: _userLocation,
          initialStatus: _mapStatusMessage,
        ),
        const NewsPage(),
      ];

  Future<void> _onItemTap(int index) async {
    if (index != 1) {
      setState(() => _currentIndex = index);
      return;
    }

    if (_isResolvingMapAccess) {
      return;
    }

    setState(() => _isResolvingMapAccess = true);

    final locationResult = await _resolveLocationBeforeMap();

    if (!mounted) {
      return;
    }

    setState(() {
      _isResolvingMapAccess = false;
      _userLocation = locationResult.userLocation;
      _mapStatusMessage = locationResult.message;
      _currentIndex = locationResult.allowOpenMap ? 1 : 0;
    });

    if (!locationResult.allowOpenMap) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(locationResult.message)),
      );
    }
  }

  Future<_MapAccessResult> _resolveLocationBeforeMap() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return const _MapAccessResult(
          allowOpenMap: false,
          message: 'Activa la ubicacion del dispositivo para abrir el mapa.',
        );
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied) {
        return const _MapAccessResult(
          allowOpenMap: false,
          message: 'Debes otorgar permiso de ubicacion para ingresar al mapa.',
        );
      }

      if (permission == LocationPermission.deniedForever) {
        return const _MapAccessResult(
          allowOpenMap: false,
          message:
              'Permiso denegado permanentemente. Habilitalo desde ajustes del sistema.',
        );
      }

      final position = await Geolocator.getCurrentPosition();
      return _MapAccessResult(
        allowOpenMap: true,
        userLocation: LatLng(position.latitude, position.longitude),
        message: 'Ubicacion detectada. Mostrando tu posicion en el mapa.',
      );
    } catch (_) {
      return const _MapAccessResult(
        allowOpenMap: false,
        message:
            'No se pudo obtener tu ubicacion en este momento. Intenta nuevamente.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onItemTap,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.map_outlined), label: 'Mapa'),
          BottomNavigationBarItem(icon: Icon(Icons.newspaper_outlined), label: 'Noticias'),
        ],
      ),
    );
  }
}

class _MapAccessResult {
  const _MapAccessResult({
    required this.allowOpenMap,
    required this.message,
    this.userLocation,
  });

  final bool allowOpenMap;
  final String message;
  final LatLng? userLocation;
}


