import 'dart:io';

import 'package:flutter/material.dart';
import 'package:pets_p2/pet.dart';

class PetCard extends StatelessWidget {

  final Pet pet;
  final VoidCallback onDelete;
  final VoidCallback onTap;

  const PetCard({
    super.key,
    required this.pet,
    required this.onDelete,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return Card(

      elevation: 4,

      child: ListTile(

        leading: Hero(

          tag: pet.id,

          child: pet.foto.isNotEmpty

              ? CircleAvatar(
                  backgroundImage: FileImage(File(pet.foto)),
                  onBackgroundImageError: (_, __) {},
                )

              : const CircleAvatar(
                  child: Icon(Icons.pets),
                ),
        ),

        title: Text(
          pet.nome,
        ),

        subtitle: Text(
          "${pet.especie} - ${pet.idade} anos",
        ),

        trailing: IconButton(
          icon: const Icon(Icons.delete),
          onPressed: onDelete,
        ),

        onTap: onTap,
      ),
    );
  }
}