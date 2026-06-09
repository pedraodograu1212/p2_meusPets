import 'package:flutter/material.dart';
import 'package:pets_p2/home.dart';

class MeuPetApp extends StatelessWidget {
  const MeuPetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Meu Pet",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
        ),
      ),
      home: const Home(),
    );
  }
}