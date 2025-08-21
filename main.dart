import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hello World',
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _mostrarAlerta(BuildContext context) {
    showDialog(context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Aviso"),
            content: Text("Você apertou o botão"),
            actions: [
                TextButton(onPressed: () {
                  Navigator.of(context).pop();
                }, child: Text("OK"),
              ),
            ],
          );
        }
    );
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("Olá Mundo Flutter",
          style: TextStyle(
            color: Colors.yellow, // cor do texto
            fontSize: 22,
          ),
        ),
        backgroundColor: Colors.blueAccent,
        actions: [
          IconButton(onPressed: () {
            print("Olá Mundo!");
          }, icon: Icon(Icons.check))
        ],
      ),
      body: Container(
        color: Colors.blue[100], // cor de fundo da Column
        width: double.infinity,
        child: Column(
          children: [
            Image.network("https://professorburnes.com.br/imgs/carica.webp"),
            Text("Bacon"),
            ElevatedButton(onPressed: () {
              print("Oi de novo!");
              _mostrarAlerta(context);
            }, child: Text("Aperte me"))
          ],
        ),
      ),
    );
  }
}
