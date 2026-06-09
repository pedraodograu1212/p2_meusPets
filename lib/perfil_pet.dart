import 'dart:io';

import 'package:flutter/material.dart';
import 'package:pets_p2/pet.dart';

class PerfilPet extends StatelessWidget {

  final Pet pet;

  const PerfilPet({
    super.key,
    required this.pet,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text(pet.nome),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(

        child: Padding(

          padding: const EdgeInsets.all(20),

          child: AnimatedContainer(

            duration: const Duration(
              milliseconds: 800,
            ),

            curve: Curves.easeInOut,

            child: Column(

              children: [

                Hero(
                  tag: pet.id,
                  child: pet.foto.isNotEmpty
                      ? CircleAvatar(
                          radius: 90,
                          backgroundImage: FileImage(File(pet.foto)),
                          onBackgroundImageError: (_, __) {},
                        )
                      : const CircleAvatar(
                          radius: 90,
                          child: Icon(
                            Icons.pets,
                            size: 80,
                          ),
                        ),
                ),

                const SizedBox(height: 20),

                Text(

                  pet.nome,

                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),

                ),

                const SizedBox(height: 25),

                Card(

                  elevation: 4,

                  child: ListTile(

                    leading: const Icon(
                      Icons.pets,
                      color: Colors.orange,
                    ),

                    title: const Text(
                      "Nome",
                    ),

                    subtitle: Text(
                      pet.nome,
                    ),

                  ),

                ),

                Card(

                  elevation: 4,

                  child: ListTile(

                    leading: const Icon(
                      Icons.category,
                      color: Colors.blue,
                    ),

                    title: const Text(
                      "Espécie",
                    ),

                    subtitle: Text(
                      pet.especie,
                    ),

                  ),

                ),

                Card(

                  elevation: 4,

                  child: ListTile(

                    leading: const Icon(
                      Icons.cake,
                      color: Colors.green,
                    ),

                    title: const Text(
                      "Idade",
                    ),

                    subtitle: Text(
                      "${pet.idade} anos",
                    ),

                  ),

                ),

                const SizedBox(height: 20),

                Container(

                  width: double.infinity,

                  padding: const EdgeInsets.all(16),

                  decoration: BoxDecoration(

                    color: Colors.orange.shade100,

                    borderRadius:
                        BorderRadius.circular(12),

                  ),

                  child: const Column(

                    children: [

                      Icon(
                        Icons.favorite,
                        color: Colors.red,
                        size: 40,
                      ),

                      SizedBox(height: 10),

                      Text(
                        "Cuide bem do seu melhor amigo!",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),

                    ],
                  ),

                ),

              ],

            ),

          ),

        ),

      ),

    );

  }

}