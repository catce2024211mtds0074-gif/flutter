class ContatoModel {
  int? id;
  String nome;
  String email;
  double latitude;
  double longitude;

  ContatoModel({
    this.id,
    required this.nome,
    required this.email,
    required this.latitude,
    required this.longitude,
  });

  factory ContatoModel.fromMap(Map<String, dynamic> map) {
    return ContatoModel(
      id: map['id'],
      nome: map['nome'],
      email: map['email'],
      latitude: (map['latitude'] as num).toDouble(),
      longitude: (map['longitude'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nome': nome,
      'email': email,
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}
