class Pet {
  int id;
  String nome;
  String especie;
  String idade;
  String foto;

  Pet({
    required this.id,
    required this.nome,
    required this.especie,
    required this.idade,
    required this.foto,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nome': nome,
      'especie': especie,
      'idade': idade,
      'foto': foto,
    };
  }

  factory Pet.fromMap(Map<String, dynamic> map) {
    return Pet(
      id: map['id'] as int,
      nome: map['nome'] as String,
      especie: map['especie'] as String,
      idade: map['idade'] as String,
      foto: (map['foto'] as String?) ?? '',
    );
  }
}
