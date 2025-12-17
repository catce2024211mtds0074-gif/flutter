class PetModel {
  int? id;
  String nome;
  String cor;
  int idade;
  int tutorId; 

  PetModel({
    this.id,
    required this.nome,
    required this.cor,
    required this.idade,
    required this.tutorId,
  });

  factory PetModel.fromMap(Map<String, dynamic> map) {
    return PetModel(
      id: map['id'],
      nome: map['nome'],
      cor: map['cor'],
      idade: map['idade'],
      tutorId: map['tutor_id'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nome': nome,
      'cor': cor,
      'idade': idade,
      'tutor_id': tutorId,
    };
  }
}
