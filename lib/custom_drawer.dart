import 'package:flutter/material.dart';

class CustomDrawer extends StatelessWidget {
  final void Function(int indice)? onPaginaSelecionada;

  const CustomDrawer({
    super.key,
    this.onPaginaSelecionada,
  });

  void _irParaPagina(BuildContext context, int indice) {
    Navigator.pop(context);
    onPaginaSelecionada?.call(indice);
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              color: Colors.orange,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(
                  Icons.pets,
                  size: 60,
                  color: Colors.white,
                ),
                SizedBox(height: 10),
                Text(
                  'Meu Pet',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.pets),
            title: const Text('Meus Pets'),
            onTap: () => _irParaPagina(context, 0),
          ),
          ListTile(
            leading: const Icon(Icons.vaccines),
            title: const Text('Vacinas'),
            onTap: () => _irParaPagina(context, 1),
          ),
          ListTile(
            leading: const Icon(Icons.medical_services),
            title: const Text('Consultas'),
            onTap: () => _irParaPagina(context, 2),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('Sobre'),
            subtitle: const Text('Trabalho Final Flutter'),
            onTap: () {
              Navigator.pop(context);
              showAboutDialog(
                context: context,
                applicationName: 'Meu Pet',
                applicationVersion: '1.0',
                applicationLegalese: 'Desenvolvido em Flutter',
              );
            },
          ),
        ],
      ),
    );
  }
}
