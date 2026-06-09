import 'package:flutter/material.dart';

class Vacinas extends StatefulWidget {
  const Vacinas({super.key});

  @override
  State<Vacinas> createState() => _VacinasState();
}

class _VacinasState extends State<Vacinas> {
  final List<String> vacinas = [
    "Rex|V10|10/01/2026|09:00",
    "Mel|Antirrábica|15/02/2026|14:30",
    "Thor|Giárdia|01/03/2026|10:15",
  ];

  final _petController = TextEditingController();
  final _vacinaController = TextEditingController();
  final _dataController = TextEditingController();
  final _horarioController = TextEditingController();

  @override
  void dispose() {
    _petController.dispose();
    _vacinaController.dispose();
    _dataController.dispose();
    _horarioController.dispose();
    super.dispose();
  }

  void adicionarVacina() {
    if (_petController.text.trim().isEmpty ||
        _vacinaController.text.trim().isEmpty ||
        _dataController.text.trim().isEmpty ||
        _horarioController.text.trim().isEmpty) {
      return;
    }

    setState(() {
      vacinas.add(
        "${_petController.text}|${_vacinaController.text}|${_dataController.text}|${_horarioController.text}",
      );
    });

    _petController.clear();
    _vacinaController.clear();
    _dataController.clear();
    _horarioController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Vacina adicionada com sucesso!',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Column(
        children: [
          TextField(
            controller: _petController,
            decoration: const InputDecoration(
              labelText: 'Nome do Pet',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.pets),
            ),
          ),

          const SizedBox(height: 10),

          TextField(
            controller: _vacinaController,
            decoration: const InputDecoration(
              labelText: 'Nome da Vacina',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.vaccines),
            ),
          ),

          const SizedBox(height: 10),

          TextField(
            controller: _dataController,
            decoration: const InputDecoration(
              labelText: 'Data da Vacinação',
              hintText: '10/06/2026',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.calendar_month),
            ),
          ),

          const SizedBox(height: 10),

          TextField(
            controller: _horarioController,
            decoration: const InputDecoration(
              labelText: 'Horário',
              hintText: '14:30',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.access_time),
            ),
          ),

          const SizedBox(height: 15),

          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: adicionarVacina,
              icon: const Icon(Icons.add),
              label: const Text(
                "Adicionar Vacina",
              ),
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: ListView.builder(
              itemCount: vacinas.length,
              itemBuilder: (context, index) {
                final dados = vacinas[index].split('|');

                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: const CircleAvatar(
                      child: Icon(
                        Icons.vaccines,
                        color: Colors.green,
                      ),
                    ),
                    title: Text(
                      dados[0],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text("Vacina: ${dados[1]}"),
                        Text("Data: ${dados[2]}"),
                        Text("Horário: ${dados[3]}"),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
