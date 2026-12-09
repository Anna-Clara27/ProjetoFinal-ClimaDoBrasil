class DiaPrevisao {
  DateTime data;
  int codigo;
  double maxima;
  double minima;
  int? chuva;

  DiaPrevisao({
    required this.data,
    required this.codigo,
    required this.maxima,
    required this.minima,
    this.chuva,
  });
}

class Previsao {
  double temperatura;
  double sensacao;
  int umidade;
  double vento;
  int codigo;
  List<DiaPrevisao> dias;

  Previsao({
    required this.temperatura,
    required this.sensacao,
    required this.umidade,
    required this.vento,
    required this.codigo,
    required this.dias,
  });

  factory Previsao.fromJson(Map<String, dynamic> json) {
    final atual = json['current'];
    final diario = json['daily'];

    final dias = <DiaPrevisao>[];
    final datas = diario['time'] as List;
    for (var i = 0; i < datas.length; i++) {
      dias.add(
        DiaPrevisao(
          data: DateTime.parse(datas[i]),
          codigo: (diario['weather_code'][i] as num).toInt(),
          maxima: (diario['temperature_2m_max'][i] as num).toDouble(),
          minima: (diario['temperature_2m_min'][i] as num).toDouble(),
          chuva: (diario['precipitation_probability_max'][i] as num?)?.toInt(),
        ),
      );
    }

    return Previsao(
      temperatura: (atual['temperature_2m'] as num).toDouble(),
      sensacao: (atual['apparent_temperature'] as num).toDouble(),
      umidade: (atual['relative_humidity_2m'] as num).toInt(),
      vento: (atual['wind_speed_10m'] as num).toDouble(),
      codigo: (atual['weather_code'] as num).toInt(),
      dias: dias,
    );
  }
}
