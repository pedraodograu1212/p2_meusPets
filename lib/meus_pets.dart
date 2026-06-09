import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pets_p2/cadastro_pet.dart';
import 'package:pets_p2/image_service.dart';
import 'package:pets_p2/pet.dart';
import 'package:pets_p2/pet_card.dart';
import 'package:pets_p2/pet_dao.dart';
import 'package:pets_p2/perfil_pet.dart';
import 'package:pets_p2/pets_carousel.dart';

class MeusPets extends StatefulWidget {
  const MeusPets({super.key});

  @override
  State<MeusPets> createState() => _MeusPetsState();
}

class _MeusPetsState extends State<MeusPets> {
  List<Pet> _pets = [];

  final _nomeController = TextEditingController();
  final _especieController = TextEditingController();
  final _idadeController = TextEditingController();

  String _foto = '';
  bool _carregando = false;

  @override
  void initState() {
    super.initState();
    atualizarLista();
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _especieController.dispose();
    _idadeController.dispose();
    super.dispose();
  }

  Future<void> atualizarLista() async {
    try {
      final lista = await PetDAO.obterPets();

      print("TOTAL DE PETS: ${lista.length}");

      if (!mounted) return;

      setState(() {
        _pets = lista;
      });
    } catch (erro) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Erro ao carregar pets: $erro',
          ),
        ),
      );
    }
  }

  Future<void> selecionarImagem() async {
    try {
      final picker = ImagePicker();

      final imagem = await picker.pickImage(
        source: ImageSource.gallery,
      );

      if (imagem == null || !mounted) return;

      final caminhoPermanente =
          await ImageService.salvarImagemPermanente(
        imagem.path,
      );

      if (!mounted) return;

      setState(() {
        _foto = caminhoPermanente;
      });
    } catch (erro) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Erro ao selecionar imagem: $erro',
          ),
        ),
      );
    }
  }

  Future<void> adicionarPet() async {
    if (_nomeController.text.trim().isEmpty ||
        _especieController.text.trim().isEmpty ||
        _idadeController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Preencha todos os campos',
          ),
        ),
      );
      return;
    }

    setState(() {
      _carregando = true;
    });

    try {
      final pet = Pet(
        id: 0,
        nome: _nomeController.text.trim(),
        especie: _especieController.text.trim(),
        idade: _idadeController.text.trim(),
        foto: _foto,
      );

      await PetDAO.incluirPet(pet);

      _nomeController.clear();
      _especieController.clear();
      _idadeController.clear();

      if (!mounted) return;

      setState(() {
        _foto = '';
      });

      await atualizarLista();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Pet cadastrado com sucesso!',
          ),
        ),
      );
    } catch (erro) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Erro ao cadastrar pet: $erro',
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _carregando = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(15),
      children: [
        Card(
          color: Colors.orange.shade100,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Total de Pets: ${_pets.length}',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),

        const SizedBox(height: 15),

        PetsCarousel(
          pets: _pets,
        ),

        const SizedBox(height: 20),

        CadastroPetForm(
          nomeController: _nomeController,
          especieController: _especieController,
          idadeController: _idadeController,
          foto: _foto,
          onSelecionarImagem: selecionarImagem,
          onCadastrar: _carregando
              ? () {}
              : adicionarPet,
        ),

        if (_carregando) ...[
          const SizedBox(height: 12),
          const Center(
            child: CircularProgressIndicator(),
          ),
        ],

        const SizedBox(height: 20),

        if (_pets.isEmpty)
          const Center(
            child: Text(
              'Nenhum pet cadastrado ainda.',
              style: TextStyle(
                fontSize: 16,
              ),
            ),
          ),

        ..._pets.map(
          (pet) => PetCard(
            pet: pet,
            onDelete: () async {
              final excluido =
                  await PetDAO.excluirPet(
                pet.id,
              );

              if (!mounted) return;

              if (excluido) {
                await atualizarLista();

                ScaffoldMessenger.of(context)
                    .showSnackBar(
                  SnackBar(
                    content: Text(
                      '${pet.nome} removido',
                    ),
                  ),
                );
              }
            },
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      PerfilPet(pet: pet),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}