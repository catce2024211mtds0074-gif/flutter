import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:projeto/database/database_helper.dart';
import 'package:projeto/models/contato_model.dart';

class MapaView extends StatefulWidget {
  const MapaView({super.key});

  @override
  State<MapaView> createState() => _MapaViewState();
}

class _MapaViewState extends State<MapaView> {
  
  final Completer<GoogleMapController> _controller = Completer();

  
  static const CameraPosition _posicaoInicial = CameraPosition(
    target: LatLng(-5.08921, -42.8016), 
    zoom: 14.0,
  );

  
  final Set<Marker> _marcadores = {};

  @override
  void initState() {
    super.initState();
    _carregarMarcadores();
  }

  void _carregarMarcadores() async {
    
    final dbHelper = DatabaseHelper.instance;
    List<ContatoModel> contatos = await dbHelper.getTodosContatos();

    
    for (var contato in contatos) {
      final marcador = Marker(
        markerId: MarkerId(contato.id.toString()),
        position: LatLng(contato.latitude, contato.longitude),
        
        infoWindow: InfoWindow(title: contato.nome),
      );
      setState(() {
        _marcadores.add(marcador);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mapa de Contatos')),
      body: GoogleMap(
        mapType: MapType.normal,
        initialCameraPosition: _posicaoInicial,
        onMapCreated: (GoogleMapController controller) {
          _controller.complete(controller);
        },
        
        markers: _marcadores,
      
        myLocationEnabled: true,
        myLocationButtonEnabled: true,
      ),
    );
  }
}
