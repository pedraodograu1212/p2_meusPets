import 'dart:io';

import 'package:flutter/material.dart';
import 'package:pets_p2/pet.dart';

class PetsCarousel extends StatefulWidget {
  final List<Pet> pets;

  const PetsCarousel({
    super.key,
    required this.pets,
  });

  @override
  State<PetsCarousel> createState() => _PetsCarouselState();
}

class _PetsCarouselState extends State<PetsCarousel> {
  late final PageController _controller;

  @override
  void initState() {
    super.initState();

    _controller = PageController(
      viewportFraction: 0.85,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.pets.isEmpty) {
      return Container(
        height: 250,
        alignment: Alignment.center,
        child: const Text(
          "Nenhum pet cadastrado",
          style: TextStyle(
            fontSize: 16,
          ),
        ),
      );
    }

    return SizedBox(
      height: 250,
      child: PageView.builder(
        controller: _controller,
        scrollDirection: Axis.horizontal,
        physics: const PageScrollPhysics(),
        itemCount: widget.pets.length,
        itemBuilder: (context, index) {
          final pet = widget.pets[index];

          return Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
            ),
            child: Card(
              elevation: 8,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  pet.foto.isNotEmpty
                      ? Image.file(
                          File(pet.foto),
                          fit: BoxFit.cover,
                          errorBuilder: (
                            context,
                            error,
                            stackTrace,
                          ) {
                            return Container(
                              color: Colors.orange.shade100,
                              child: const Center(
                                child: Icon(
                                  Icons.pets,
                                  size: 80,
                                  color: Colors.orange,
                                ),
                              ),
                            );
                          },
                        )
                      : Container(
                          color: Colors.orange.shade100,
                          child: const Center(
                            child: Icon(
                              Icons.pets,
                              size: 80,
                              color: Colors.orange,
                            ),
                          ),
                        ),

                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      color: Colors.black54,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            pet.nome,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Text(
                            pet.especie,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 15,
                            ),
                          ),

                          Text(
                            "Idade: ${pet.idade}",
                            style: const TextStyle(
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}