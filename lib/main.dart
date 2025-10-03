import 'package:flutter/material.dart';
import 'package:app3/widgets/molecules/custom_button.dart';
import 'package:app3/widgets/molecules/info_card.dart'; 

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Atomic Design Widgets',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Widgets Moleculares'),
      ),
      body: SingleChildScrollView( 
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              
              CustomButton(
                text: 'Presione el boton',
                iconData: Icons.play_arrow,
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Botón clicado!')),
                  );
                },
              ),
              const SizedBox(height: 20),

              
              CustomButton(
                text: 'Otro boton',
                iconData: Icons.settings,
                backgroundColor: Colors.orange,
                textColor: Colors.white,
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Otro Botón clicado!')),
                  );
                },
              ),
              const SizedBox(height: 30),

              
              InfoCard(
                iconData: Icons.check_circle_outline,
                title: 'Programacion Moviles 2',
                description: 'Felicidades, has completado exitosamente la tarea asignada.',
                backgroundColor: Colors.green.shade50,
                iconColor: Colors.green,
                titleColor: Colors.green.shade900,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}