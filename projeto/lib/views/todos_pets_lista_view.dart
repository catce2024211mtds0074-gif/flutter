import 'package:flutter/material.dart';
import 'package:projeto/database/database_helper.dart';
import 'package:projeto/models/pet_model.dart';

class TodosPetsListaView extends StatefulWidget {
  const TodosPetsListaView({super.key});

  @override
  State<TodosPetsListaView> createState() => _TodosPetsListaViewState();
}

class _TodosPetsListaViewState extends State<TodosPetsListaView> {
  final dbHelper = DatabaseHelper.instance;
  List<PetModel> todosOsPets = [];

  @override
  void initState() {
    super.initState();
    _carregarTodosOsPets();
  }

  void _carregarTodosOsPets() async {
    final pets = await dbHelper.getTodosOsPets();
    setState(() {
      todosOsPets = pets;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todos os Felinos')),
      body: todosOsPets.isEmpty
          ? const Center(child: Text('Nenhum pet cadastrado no aplicativo.'))
          : ListView.builder(
              padding: const EdgeInsets.all(8.0),
              itemCount: todosOsPets.length,
              itemBuilder: (context, index) {
                final pet = todosOsPets[index];
                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(vertical: 6.0),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Colors.brown,
                      child: Icon(Icons.pets, color: Colors.white),
                    ),
                    title: Text(
                      pet.nome,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),

                    subtitle: Text(
                      'Cor: ${pet.cor} | Idade: ${pet.idade} anos',
                    ),
                  ),
                );
              },
            ),
    );
  }
}
