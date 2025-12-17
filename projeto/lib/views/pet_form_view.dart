import 'package:flutter/material.dart';
import 'package:projeto/database/database_helper.dart';
import 'package:projeto/models/pet_model.dart';

class PetFormView extends StatefulWidget {
  final int tutorId;
  final PetModel? pet; 

  const PetFormView({super.key, required this.tutorId, this.pet});

  @override
  State<PetFormView> createState() => _PetFormViewState();
}

class _PetFormViewState extends State<PetFormView> {
  final _formKey = GlobalKey<FormState>();
  final _nomeController = TextEditingController();
  
  final _corController = TextEditingController();
  final _idadeController = TextEditingController();

  final dbHelper = DatabaseHelper.instance;

  @override
  void initState() {
    super.initState();
    
    if (widget.pet != null) {
      _nomeController.text = widget.pet!.nome;
      _corController.text = widget.pet!.cor; 
      _idadeController.text = widget.pet!.idade.toString();
    }
  }

  void _salvarPet() async {
    if (_formKey.currentState!.validate()) {
      
      if (widget.pet != null) {
        final petAtualizado = PetModel(
          id: widget.pet!.id,
          nome: _nomeController.text,
          cor: _corController.text, 
          idade: int.tryParse(_idadeController.text) ?? 0,
          tutorId: widget.tutorId,
        );
        await dbHelper.atualizarPet(petAtualizado);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Pet atualizado com sucesso!')),
        );
      } 
      
      else {
        final novoPet = PetModel(
          nome: _nomeController.text,
          cor: _corController.text, 
          idade: int.tryParse(_idadeController.text) ?? 0,
          tutorId: widget.tutorId, 
        );
        await dbHelper.inserirPet(novoPet);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Pet salvo com sucesso!')),
        );
      }
    
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.pet == null ? 'Novo Pet' : 'Editar Pet'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nomeController,
                decoration: const InputDecoration(labelText: 'Nome do Pet'),
                validator: (value) =>
                    value!.isEmpty ? 'Por favor, insira o nome' : null,
              ),
              const SizedBox(height: 16),
              
              TextFormField(
                controller: _corController,
                decoration: const InputDecoration(labelText: 'Cor'),
                validator: (value) =>
                    value!.isEmpty ? 'Por favor, insira a cor' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _idadeController,
                decoration: const InputDecoration(labelText: 'Idade'),
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value!.isEmpty ? 'Por favor, insira a idade' : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _salvarPet,
                child: const Text('Salvar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
