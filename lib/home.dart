import 'package:flutter/material.dart';
import 'package:pets_p2/meus_pets.dart';
import 'package:pets_p2/vacinas.dart';
import 'package:pets_p2/consultas.dart';
import 'package:pets_p2/custom_drawer.dart';
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  int _paginaAtual = 0;

  final List<Widget> _paginas = const [
    MeusPets(),
    Vacinas(),
    Consultas(),
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Meu Pet"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),

      drawer: CustomDrawer(
        onPaginaSelecionada: (indice) {
          setState(() {
            _paginaAtual = indice;
          });
        },
      ),

      body: _paginas[_paginaAtual],

      bottomNavigationBar: BottomNavigationBar(

        currentIndex: _paginaAtual,

        onTap: (indice){
          setState(() {
            _paginaAtual = indice;
          });
        },

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.pets),
            label: "Pets",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.vaccines),
            label: "Vacinas",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.medical_services),
            label: "Consultas",
          ),

        ],
      ),
    );
  }
}