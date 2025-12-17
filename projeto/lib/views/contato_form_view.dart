import 'package:flutter/material.dart';
import 'package:projeto/database/database_helper.dart';
import 'package:projeto/models/contato_model.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

class ContatoFormView extends StatefulWidget {
  final ContatoModel? contato;
  const ContatoFormView({super.key, this.contato});

  @override
  State<ContatoFormView> createState() => _ContatoFormViewState();
}

class _ContatoFormViewState extends State<ContatoFormView> {
  final _formKey = GlobalKey<FormState>();
  final _nomeController = TextEditingController();
  final _emailController = TextEditingController();
  final _latitudeController = TextEditingController();
  final _longitudeController = TextEditingController();

  final dbHelper = DatabaseHelper.instance;

  @override
  void initState() {
    super.initState();
    if (widget.contato != null) {
      _nomeController.text = widget.contato!.nome;
      _emailController.text = widget.contato!.email;
      _latitudeController.text = widget.contato!.latitude.toString();
      _longitudeController.text = widget.contato!.longitude.toString();
    }
  }

  void _obterLocalizacaoAtual() async {
    bool isLocationServiceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!isLocationServiceEnabled) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Por favor, habilite o serviço de localização (GPS).')));
      return;
    }

    var status = await Permission.location.request();
    if (status.isGranted) {
      try {
        Position position = await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.high);
        setState(() {
          _latitudeController.text = position.latitude.toString();
          _longitudeController.text = position.longitude.toString();
        });
      } catch (e) {
        print("Erro ao obter localização: $e");
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Não foi possível obter a localização.')));
      }
    } else {
      print("Permissão de localização negada.");
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('A permissão de localização é necessária.')));
    }
  }

  
  void _salvarContato() async {
  
    if (_formKey.currentState!.validate()) {

      if (widget.contato != null) {
        final contatoAtualizado = ContatoModel(
          id: widget.contato!.id, 
          nome: _nomeController.text,
          email: _emailController.text,
          latitude: double.tryParse(_latitudeController.text) ?? 0.0,
          longitude: double.tryParse(_longitudeController.text) ?? 0.0,
        );
        await dbHelper.atualizarContato(contatoAtualizado);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Tutor atualizado com sucesso!')),
        );
      }
      
      else {
        final novoContato = ContatoModel(
          nome: _nomeController.text,
          email: _emailController.text,
          latitude: double.tryParse(_latitudeController.text) ?? 0.0,
          longitude: double.tryParse(_longitudeController.text) ?? 0.0,
        );
        await dbHelper.inserirContato(novoContato);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Tutor salvo com sucesso!')),
        );
      }
      
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.contato == null ? 'Novo Tutor' : 'Editar Tutor'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nomeController,
                decoration: const InputDecoration(labelText: 'Nome do Tutor'),
                validator: (value) =>
                    value!.isEmpty ? 'Por favor, insira o nome' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
                validator: (value) =>
                    value!.isEmpty ? 'Por favor, insira o email' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _latitudeController,
                decoration: const InputDecoration(labelText: 'Latitude'),
                keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                validator: (value) =>
                    value!.isEmpty ? 'Por favor, insira a latitude' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _longitudeController,
                decoration: const InputDecoration(labelText: 'Longitude'),
                keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                validator: (value) =>
                    value!.isEmpty ? 'Por favor, insira a longitude' : null,
              ),
              const SizedBox(height: 16),
              TextButton.icon(
                icon: const Icon(Icons.location_on),
                label: const Text('Obter Localização Atual'),
                onPressed: _obterLocalizacaoAtual,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _salvarContato,
                child: const Text('Salvar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
