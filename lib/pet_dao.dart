import 'package:flutter/material.dart';
import 'package:pets_p2/pet.dart';
import 'package:sqflite/sqflite.dart' as sql;

class PetDAO {
  static Future<void> criarTabela(sql.Database database) async {
    await database.execute("""
      CREATE TABLE pets(
        id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
        nome TEXT NOT NULL,
        especie TEXT NOT NULL,
        idade TEXT NOT NULL,
        foto TEXT
      )
    """);
  }

  static Future<sql.Database> db() async {
    return sql.openDatabase(
      "meupet.db",
      version: 1,
      onCreate: (sql.Database database, int version) async {
        await criarTabela(database);
      },
    );
  }

  static Future<int> incluirPet(Pet pet) async {
    final db = await PetDAO.db();

    return await db.insert(
      "pets",
      {
        "nome": pet.nome,
        "especie": pet.especie,
        "idade": pet.idade,
        "foto": pet.foto,
      },
      conflictAlgorithm: sql.ConflictAlgorithm.replace,
    );
  }

  static Future<List<Pet>> obterPets() async {
    final db = await PetDAO.db();

    final List<Map<String, dynamic>> maps =
        await db.query(
      "pets",
      orderBy: "nome ASC",
    );

    return List.generate(
      maps.length,
      (index) => Pet.fromMap(maps[index]),
    );
  }

  static Future<Pet?> obterPetPorId(int id) async {
    final db = await PetDAO.db();

    final resultado = await db.query(
      "pets",
      where: "id = ?",
      whereArgs: [id],
    );

    if (resultado.isEmpty) {
      return null;
    }

    return Pet.fromMap(resultado.first);
  }

  static Future<int> alterarPet(Pet pet) async {
    final db = await PetDAO.db();

    return await db.update(
      "pets",
      {
        "nome": pet.nome,
        "especie": pet.especie,
        "idade": pet.idade,
        "foto": pet.foto,
      },
      where: "id = ?",
      whereArgs: [pet.id],
    );
  }

  static Future<bool> excluirPet(int id) async {
    final db = await PetDAO.db();

    try {
      await db.delete(
        "pets",
        where: "id = ?",
        whereArgs: [id],
      );

      return true;
    } catch (erro) {
      debugPrint(
        "Erro ao excluir pet: $erro",
      );

      return false;
    }
  }

  static Future<int> quantidadePets() async {
    final db = await PetDAO.db();

    final resultado = await db.rawQuery(
      "SELECT COUNT(*) as total FROM pets",
    );

    return resultado.first["total"] as int;
  }
}