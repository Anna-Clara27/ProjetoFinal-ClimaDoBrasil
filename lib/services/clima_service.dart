import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/cidade.dart';
import '../models/previsao.dart';

class ClimaService {
  // Busca cidades brasileiras pelo nome (API de geocodificação).
  static Future<List<Cidade>> buscarCidades(String nome) async {
    final url = Uri.https('geocoding-api.open-meteo.com', '/v1/search', {
      'name': nome,
      'count': '10',
      'language': 'pt',
      'countryCode': 'BR',
      'format': 'json',
    });

    final resposta = await http.get(url);

    if (resposta.statusCode == 200) {
      final dados = json.decode(utf8.decode(resposta.bodyBytes));
      final List? resultados = dados['results'];
      if (resultados == null) return [];

      return resultados.map((item) {
        return Cidade(
          nome: item['name'],
          estado: item['admin1'] ?? '',
          latitude: (item['latitude'] as num).toDouble(),
          longitude: (item['longitude'] as num).toDouble(),
        );
      }).toList();
    }

    throw Exception('Erro ao buscar cidades.');
  }

  // Preenche a temperatura e o clima atuais de várias cidades em uma só chamada.
  static Future<void> atualizarClima(List<Cidade> cidades) async {
    if (cidades.isEmpty) return;

    final url = Uri.https('api.open-meteo.com', '/v1/forecast', {
      'latitude': cidades.map((c) => c.latitude).join(','),
      'longitude': cidades.map((c) => c.longitude).join(','),
      'current': 'temperature_2m,weather_code',
      'timezone': 'auto',
    });

    final resposta = await http.get(url);

    if (resposta.statusCode != 200) {
      throw Exception('Erro ao buscar o clima.');
    }

    final dados = json.decode(utf8.decode(resposta.bodyBytes));
    // Com uma cidade a API retorna um objeto; com várias, uma lista.
    final List lista = dados is List ? dados : [dados];

    for (var i = 0; i < cidades.length && i < lista.length; i++) {
      final atual = lista[i]['current'];
      cidades[i].temperatura = (atual['temperature_2m'] as num?)?.toDouble();
      cidades[i].codigo = (atual['weather_code'] as num?)?.toInt();
    }
  }

  // Previsão detalhada de uma cidade (agora e próximos 7 dias).
  static Future<Previsao> previsao(Cidade cidade) async {
    final url = Uri.https('api.open-meteo.com', '/v1/forecast', {
      'latitude': cidade.latitude.toString(),
      'longitude': cidade.longitude.toString(),
      'current':
          'temperature_2m,apparent_temperature,relative_humidity_2m,wind_speed_10m,weather_code',
      'daily':
          'weather_code,temperature_2m_max,temperature_2m_min,precipitation_probability_max',
      'timezone': 'auto',
      'forecast_days': '7',
    });

    final resposta = await http.get(url);

    if (resposta.statusCode == 200) {
      return Previsao.fromJson(json.decode(utf8.decode(resposta.bodyBytes)));
    }

    throw Exception('Erro ao buscar a previsão.');
  }
}
