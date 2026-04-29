import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const MainApp(),
    ),
  );
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {

  final Random _random = Random();


  static const Color _rosa = Color.fromARGB(255, 255, 1, 115);
  static const Color _rosaClaro = Color.fromARGB(255, 255, 210, 230);
  static const Color _rosaMedia = Color.fromARGB(255, 255, 135, 189);
  static const Color _cinza = Color.fromARGB(255, 255, 0, 123);
  static const Color _vermelho = Color.fromARGB(255, 255, 0, 136);


  final List<String> _frases = [
    "Você é mais forte do que imagina.",
    "Nunca desista dos seus sonhos.",
    "Tudo começa com um passo.",
    "Confie no processo.",
    "Seu esforço vai valer a pena.",
    "Você nasceu pra dar certo.",
    "Acredite em você todos os dias.",
    "Grandes coisas levam tempo.",
    "Você consegue!",
    "Continue, você está indo bem."
  ];

  String? _fraseAtual;

 
  void _sortear() {
    final int indice = _random.nextInt(_frases.length);
    final String sorteado = _frases[indice];

    setState(() {
      _fraseAtual = sorteado;
    });

    _mostrarResultado(sorteado);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _rosaClaro,

      appBar: AppBar(
       title: Text(
  '✨ Frases Motivacionais',
  style: TextStyle(
    color: _rosa,
    fontWeight: FontWeight.bold,
  ),
),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.25),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text('${_frases.length} frases',
                    style: const TextStyle(color: Colors.white, fontSize: 13)),
              ),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

  
            ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Image.network(
                'https://petapixel.com/assets/uploads/2022/12/what-is-unsplash-800x420.jpg',
                height: 160,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 160,
                  color: _rosaMedia,
                  child: const Center(
                      child: Text('✨', style: TextStyle(fontSize: 64))),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFEEEEEE)),
              ),
              child: Text(
                _fraseAtual ?? 'Clique em sortear para ver sua frase ✨',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: _fraseAtual == null ? _cinza : _rosa,
                  fontWeight: _fraseAtual == null
                      ? FontWeight.normal
                      : FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 24),

         
            ElevatedButton.icon(
              onPressed: _sortear,
              icon: const Icon(Icons.auto_awesome),
              label: const Text(
                'GERAR FRASE',
                style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: _rosa,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 18),
                elevation: 4,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }


  void _mostrarResultado(String resultado) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 8),

              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: _rosaMedia,
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Text('✨', style: TextStyle(fontSize: 40)),
                ),
              ),

              const SizedBox(height: 16),

              const Text(
                'Sua frase do dia!!:',
                style: TextStyle(fontSize: 14, color: _cinza),
              ),

              const SizedBox(height: 8),

              Text(
                resultado,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: _rosa,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                Future.delayed(const Duration(milliseconds: 200), _sortear);
              },
              child: const Text('Sortear novamente'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('AMEI💗💓'),
            ),
          ],
        );
      },
    );
  }
}