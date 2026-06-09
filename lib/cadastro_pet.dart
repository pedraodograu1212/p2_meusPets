import 'dart:io';

import 'package:flutter/material.dart';

class CadastroPetForm extends StatelessWidget {
  final TextEditingController nomeController;
  final TextEditingController especieController;
  final TextEditingController idadeController;
  final String foto;
  final VoidCallback onSelecionarImagem;
  final VoidCallback onCadastrar;

  const CadastroPetForm({
    super.key,
    required this.nomeController,
    required this.especieController,
    required this.idadeController,
    required this.foto,
    required this.onSelecionarImagem,
    required this.onCadastrar,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: nomeController,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            labelText: 'Nome',
          ),
        ),
        const SizedBox(height: 15),
        TextField(
          controller: especieController,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            labelText: 'Espécie',
          ),
        ),
        const SizedBox(height: 15),
        TextField(
          controller: idadeController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            labelText: 'Idade',
          ),
        ),
        const SizedBox(height: 15),
        if (foto.isNotEmpty)
          Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.file(
                  File(foto),
                  height: 150,
                  width: 150,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Icon(Icons.broken_image, size: 80),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ElevatedButton.icon(
          onPressed: onSelecionarImagem,
          icon: const Icon(Icons.photo),
          label: const Text('Selecionar Foto'),
        ),
        const SizedBox(height: 15),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: onCadastrar,
            child: const Text('Cadastrar Pet'),
          ),
        ),
      ],
    );
  }
}
