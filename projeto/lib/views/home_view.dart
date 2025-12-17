import 'package:flutter/material.dart';
import 'package:projeto/views/contatos_lista_view.dart';
import 'package:projeto/views/dicas_view.dart';
import 'package:projeto/views/login_view.dart';
import 'package:projeto/views/mapa_view.dart';
import 'package:projeto/views/todos_pets_lista_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  void _fazerLogout(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginView()),
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('                        CatAmigo'),
        backgroundColor: const Color.fromARGB(206, 230, 188, 240),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Sair',
            onPressed: () {
              _fazerLogout(context);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Center(child: Image.asset('assets/r.png', height: 350)),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              children: [
                _buildMenuButton(
                  context: context,
                  label: 'Tutor',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ContatosListaView(),
                      ),
                    );
                  },
                ),
                _buildMenuButton(
                  context: context,
                  label: 'Mapa',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const MapaView()),
                    );
                  },
                ),
                _buildMenuButton(
                  context: context,
                  label: 'Dicas',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DicasView(),
                      ),
                    );
                  },
                ),

                _buildMenuButton(
                  context: context,
                  label: 'Pets',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TodosPetsListaView(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuButton({
    required BuildContext context,
    required String label,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color.fromARGB(206, 230, 188, 240),
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      onPressed: onPressed,
      child: Text(label, style: const TextStyle(fontSize: 18)),
    );
  }
}
