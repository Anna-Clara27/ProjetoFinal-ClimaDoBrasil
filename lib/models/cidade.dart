class Cidade {
  String nome;
  String estado;
  double latitude;
  double longitude;
  double? temperatura;
  int? codigo;

  Cidade({
    required this.nome,
    required this.estado,
    required this.latitude,
    required this.longitude,
    this.temperatura,
    this.codigo,
  });

  String get id => '${latitude.toStringAsFixed(2)},${longitude.toStringAsFixed(2)}';

  factory Cidade.fromJson(Map<String, dynamic> json) {
    return Cidade(
      nome: json['nome'],
      estado: json['estado'] ?? '',
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nome': nome,
      'estado': estado,
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}
