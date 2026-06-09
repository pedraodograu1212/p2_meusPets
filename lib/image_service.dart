import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class ImageService {
  static Future<String> salvarImagemPermanente(String caminhoTemporario) async {
    final diretorio = await getApplicationDocumentsDirectory();
    final pastaFotos = Directory(p.join(diretorio.path, 'fotos_pets'));

    if (!await pastaFotos.exists()) {
      await pastaFotos.create(recursive: true);
    }

    final extensao = p.extension(caminhoTemporario);
    final nomeArquivo = '${DateTime.now().millisecondsSinceEpoch}$extensao';
    final novoCaminho = p.join(pastaFotos.path, nomeArquivo);

    await File(caminhoTemporario).copy(novoCaminho);

    return novoCaminho;
  }
}
