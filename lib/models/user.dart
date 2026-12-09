class Usuario {
  String nome;
  String email;
  String senhaHash;

  Usuario({
    required this.nome,
    required this.email,
    required this.senhaHash,
  });

  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      nome: json['nome'],
      email: json['email'],
      senhaHash: json['senhaHash'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nome': nome,
      'email': email,
      'senhaHash': senhaHash,
    };
  }
}
