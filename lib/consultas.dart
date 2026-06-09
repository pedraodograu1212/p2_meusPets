import 'package:flutter/material.dart';

class Consultas extends StatefulWidget {
  const Consultas({super.key});

  @override
  State<Consultas> createState() => _ConsultasState();
}

class _ConsultasState extends State<Consultas> {
  final List<Map<String, String>> consultas = [
    {
      "pet": "Rex",
      "consulta": "Consulta Geral",
      "data": "15/04/2026",
      "hora": "09:00",
    },
    {
      "pet": "Mel",
      "consulta": "Retorno Veterinário",
      "data": "20/05/2026",
      "hora": "14:30",
    },
    {
      "pet": "Thor",
      "consulta": "Check-up",
      "data": "10/06/2026",
      "hora": "11:00",
    },
  ];

  final _petController = TextEditingController();
  final _consultaController = TextEditingController();
  final _dataController = TextEditingController();
  final _horaController = TextEditingController();

  @override
  void dispose() {
    _petController.dispose();
    _consultaController.dispose();
    _dataController.dispose();
    _horaController.dispose();
    super.dispose();
  }

  void adicionarConsulta() {
    if (_petController.text.trim().isEmpty ||
        _consultaController.text.trim().isEmpty ||
        _dataController.text.trim().isEmpty ||
        _horaController.text.trim().isEmpty) {
      return;
    }

    setState(() {
      consultas.add({
        "pet": _petController.text,
        "consulta": _consultaController.text,
        "data": _dataController.text,
        "hora": _horaController.text,
      });
    });

    _petController.clear();
    _consultaController.clear();
    _dataController.clear();
    _horaController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Consulta adicionada com sucesso!',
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
            ),
          ),

          const SizedBox(height: 10),

          TextField(
            controller: _consultaController,
            decoration: const InputDecoration(
              labelText: 'Tipo da Consulta',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 10),

          TextField(
            controller: _dataController,
            decoration: const InputDecoration(
              labelText: 'Data da Consulta',
              hintText: 'dd/mm/aaaa',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 10),

          TextField(
            controller: _horaController,
            decoration: const InputDecoration(
              labelText: 'Horário',
              hintText: '08:30',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 15),

          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: adicionarConsulta,
              icon: const Icon(Icons.add),
              label: const Text(
                "Adicionar Consulta",
              ),
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: ListView.builder(
              itemCount: consultas.length,

              itemBuilder: (context, index) {

                final consulta = consultas[index];

                return Card(
                  elevation: 4,

                  child: ListTile(
                    leading: const Icon(
                      Icons.medical_services,
                      color: Colors.blue,
                      size: 35,
                    ),

                    title: Text(
                      consulta["pet"]!,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),

                    subtitle: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [

                        Text(
                          "Consulta: ${consulta["consulta"]}",
                        ),

                        Text(
                          "Data: ${consulta["data"]}",
                        ),

                        Text(
                          "Horário: ${consulta["hora"]}",
                        ),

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