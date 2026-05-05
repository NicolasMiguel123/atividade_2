import 'package:flutter/material.dart';
import 'inicio.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Minhas Tarefas',
      theme: ThemeData(
       
       colorScheme: .fromSeed(  seedColor: Color.fromARGB(255, 54, 1, 151)),
      ),
      // home: Login(),
      routes: {
        'inicio': (context) => Inicio(),
 
      },
      initialRoute: 'inicio',
    );
  }
}