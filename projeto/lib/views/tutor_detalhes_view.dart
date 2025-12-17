import 'package:flutter/material.dart';
import 'package:projeto/database/database_helper.dart';
import 'package:projeto/models/contato_model.dart';
import 'package:projeto/models/pet_model.dart';
import 'package:projeto/views/pet_form_view.dart';

class TutorDetalhesView extends StatefulWidget {
  final ContatoModel tutor;

  const TutorDetalhesView({super.key, required this.tutor});

  @override
  State<TutorDetalhesView> createState() => _TutorDetalhesViewState();
}

class _TutorDetalhesViewState extends State<TutorDetalhesView> {
  final dbHelper = DatabaseHelper.instance;
  List<PetModel> petsDoTutor = [];

  @override
  void initState() {
    super.initState();
    _carregarPets();
  }

  void _carregarPets() async {
    final pets = await dbHelper.getPetsDoTutor(widget.tutor.id!);
    setState(() {
      petsDoTutor = pets;
    });
  }

  void _deletarPet(int id) async {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirmar Exclusão'),
          content: const Text('Você tem certeza que deseja excluir este pet?'),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancelar'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('Excluir', style: TextStyle(color: Colors.red)),
              onPressed: () async {
                await dbHelper.deletarPet(id);
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Pet excluído com sucesso!')),
                );

                _carregarPets();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.tutor.nome)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Email: ${widget.tutor.email}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 24),
            const Text(
              'Pets Cadastrados:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const Divider(thickness: 1.5),
            Expanded(
              child: petsDoTutor.isEmpty
                  ? const Center(
                      child: Text('Nenhum pet cadastrado para este tutor.'),
                    )
                  : ListView.builder(
                      itemCount: petsDoTutor.length,
                      itemBuilder: (context, index) {
                        final pet = petsDoTutor[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 4.0),
                          child: ListTile(
                            leading: const CircleAvatar(
                              child: Icon(Icons.pets),
                            ),
                            title: Text(
                              pet.nome,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              'Cor: ${pet.cor}  |  Idade: ${pet.idade} anos',
                            ),

                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(
                                    Icons.edit,
                                    color: Colors.blue,
                                  ),
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => PetFormView(
                                          tutorId: widget.tutor.id!,
                                          pet: pet,
                                        ),
                                      ),
                                    ).then((_) => _carregarPets());
                                  },
                                ),

                                IconButton(
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),
                                  onPressed: () {
                                    _deletarPet(pet.id!);
                                  },
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PetFormView(tutorId: widget.tutor.id!),
            ),
          ).then((_) {
            _carregarPets();
          });
        },
        child: const Icon(Icons.add),
        tooltip: 'Adicionar Novo Pet',
      ),
    );
  }
}
