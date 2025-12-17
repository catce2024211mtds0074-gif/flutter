class UsuarioModel {
  int? id;
  String nome;
  String email;
  String senha;

  UsuarioModel({
    this.id,
    required this.nome,
    required this.email,
    required this.senha,
  });

  factory UsuarioModel.fromMap(Map<String, dynamic> map) {
    return UsuarioModel(
      id: map['id'],
      nome: map['nome'],
      email: map['email'],
      senha: map['senha'],
    );
  }


  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nome': nome,
      'email': email,
      'senha': senha,
    };
  }
}
