import 'package:flutter/material.dart';
import 'package:projeto/database/database_helper.dart';
import 'package:projeto/models/contato_model.dart';
import 'package:projeto/views/contato_form_view.dart';
import 'package:projeto/views/tutor_detalhes_view.dart'; 

class ContatosListaView extends StatefulWidget {
  const ContatosListaView({super.key});

  @override
  State<ContatosListaView> createState() => _ContatosListaViewState();
}

class _ContatosListaViewState extends State<ContatosListaView> {
  final dbHelper = DatabaseHelper.instance;
  List<ContatoModel> contatos = [];

  @override
  void initState() {
    super.initState();
    _carregarContatos();
  }

  void _carregarContatos() async {
    final todosContatos = await dbHelper.getTodosContatos();
    setState(() {
      contatos = todosContatos;
    });
  }

  void _deletarContato(int id) async {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirmar Exclusão'),
          content: const Text('Você tem certeza que deseja excluir este tutor e todos os seus pets?'),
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
                await dbHelper.deletarContato(id);
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Tutor excluído com sucesso!')),
                );
                _carregarContatos();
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
      appBar: AppBar(
        title: const Text('Lista de Tutores'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: contatos.length,
        itemBuilder: (context, index) {
          final contato = contatos[index];
          return Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 8.0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color.fromARGB(255, 228, 166, 241),
                child: Icon(Icons.person, color: Colors.white),
              ),
              title: Text(
                contato.nome,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(contato.email),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () {
                  _deletarContato(contato.id!);
                },
              ),
            
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TutorDetalhesView(tutor: contato),
                  ),
                ).then((_) {
                  _carregarContatos();
                });
              },
              contentPadding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 16.0),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ContatoFormView()),
          ).then((_) {
            _carregarContatos();
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
