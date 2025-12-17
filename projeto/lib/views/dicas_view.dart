import 'dart:math';
import 'package:flutter/material.dart';

class DicasView extends StatefulWidget {
  const DicasView({super.key});

  @override
  State<DicasView> createState() => _DicasViewState();
}

class _DicasViewState extends State<DicasView> {
  //  LISTA DE DICAS
  final List<String> _dicas = [
    "Gatos dormem, em média, 15 horas por dia. Alguns podem dormir até 20 horas!",
    "Ronronar nem sempre significa que um gato está feliz. Eles também ronronam quando estão com dor ou assustados.",
    "Gatos não sentem o sabor doce. Eles não possuem os receptores gustativos para o açúcar.",
    "A maioria dos gatos é intolerante à lactose. Leite de vaca pode causar problemas digestivos.",
    "As vibrissas (bigodes) de um gato são órgãos táteis super sensíveis que os ajudam a medir aberturas e a sentir o ambiente.",
    "Gatos se cumprimentam esfregando o nariz. É um sinal de confiança e amizade.",
    "Uma ninhada de gatos pode ter mais de um pai. Se a fêmea acasala com múltiplos machos, os filhotes podem ser de pais diferentes.",
    "Certifique-se de que seu gato sempre tenha água fresca e limpa disponível.",
    "Arranhar é um comportamento natural. Ofereça arranhadores para que eles não estraguem os móveis.",
    "Mimar muito seu gato ,pode ser benefico para ele(a)",
  ];

  late String _dicaAtual;

  @override
  void initState() {
    super.initState();
  
    _dicaAtual = _getDicaAleatoria();
  }

  
  String _getDicaAleatoria() {
    final random = Random();
    return _dicas[random.nextInt(_dicas.length)];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dica do Dia'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              
              Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle, 
                  gradient: LinearGradient(
                    colors: [const Color.fromARGB(255, 217, 171, 235), const Color.fromARGB(255, 210, 139, 238)],
                    begin: Alignment.topLeft, 
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      spreadRadius: 4,
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32.0),
                    child: Text(
                      _dicaAtual,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color.fromARGB(255, 37, 34, 34),
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),

             
              ElevatedButton.icon(
                onPressed: () {
               
                  setState(() {
                    _dicaAtual = _getDicaAleatoria();
                  });
                },
                icon: const Icon(Icons.refresh),
                label: const Text('Nova Dica'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
