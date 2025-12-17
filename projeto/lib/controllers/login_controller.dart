import 'package:flutter/material.dart';
import 'package:projeto/views/home_view.dart';

class LoginController {
  final String _usuarioPadrao = 'lu@ifpi';
  final String _senhaPadrao = '123';

  void fazerLogin({
    required String email,
    required String senha,
    required BuildContext context,
  }) {
    if (email == _usuarioPadrao && senha == _senhaPadrao) {
      print('Login bem-sucedido!');

      _mostrarAlerta(context, 'Sucesso!', 'Login realizado com sucesso.');

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeView()),
      );
    } else {
      print('Erro no login: email ou senha inválidos.');

      _mostrarAlerta(context, 'Erro', 'Email ou senha inválidos.');
    }
  }

  void _mostrarAlerta(BuildContext context, String titulo, String mensagem) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(titulo),
          content: Text(mensagem),
          actions: <Widget>[
            TextButton(
              child: const Text('OK'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}
