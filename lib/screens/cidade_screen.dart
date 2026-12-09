import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/cidade.dart';
import '../models/previsao.dart';
import '../providers/favoritos_provider.dart';
import '../services/clima_service.dart';
import '../utils/clima.dart';
import '../widgets/icone_clima.dart';

class CidadeScreen extends StatefulWidget {
  final Cidade cidade;

  const CidadeScreen({super.key, required this.cidade});

  @override
  State<CidadeScreen> createState() => _CidadeScreenState();
}

class _CidadeScreenState extends State<CidadeScreen> {
  late Future<Previsao> previsao;

  @override
  void initState() {
    super.initState();
    previsao = ClimaService.previsao(widget.cidade);
  }

  String diaSemana(DateTime data) {
    const dias = ['Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sáb', 'Dom'];
    final dia = data.day.toString().padLeft(2, '0');
    final mes = data.month.toString().padLeft(2, '0');
    return '${dias[data.weekday - 1]} $dia/$mes';
  }

  @override
  Widget build(BuildContext context) {
    final favoritos = context.watch<FavoritosProvider>();
    final favorito = favoritos.ehFavorito(widget.cidade.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.cidade.nome),
        actions: [
          IconButton(
            onPressed: () => favoritos.alternar(widget.cidade),
            icon: Icon(
              favorito ? Icons.favorite : Icons.favorite_border,
              color: favorito ? Colors.red : null,
            ),
            tooltip: favorito ? 'Remover dos favoritos' : 'Favoritar',
          ),
        ],
      ),
      body: FutureBuilder<Previsao>(
        future: previsao,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError || !snapshot.hasData) {
            return const Center(child: Text('Erro ao carregar a previsão.'));
          }

          final dados = snapshot.data!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                IconeClima(codigo: dados.codigo, tamanho: 80),
                const SizedBox(height: 8),
                Text(
                  '${dados.temperatura.round()}°C',
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  descricaoClima(dados.codigo),
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    info(Icons.thermostat, 'Sensação',
                        '${dados.sensacao.round()}°C'),
                    info(Icons.water_drop, 'Umidade', '${dados.umidade}%'),
                    info(Icons.air, 'Vento',
                        '${dados.vento.round()} km/h'),
                  ],
                ),
                const SizedBox(height: 24),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Próximos dias',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 8),
                for (final dia in dados.dias)
                  Card(
                    child: ListTile(
                      leading: IconeClima(codigo: dia.codigo),
                      title: Text(diaSemana(dia.data)),
                      subtitle: Text(
                        '${descricaoClima(dia.codigo)}'
                        '${dia.chuva == null ? '' : ' • Chuva: ${dia.chuva}%'}',
                      ),
                      trailing: Text(
                        '${dia.minima.round()}° / ${dia.maxima.round()}°',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                const SizedBox(height: 16),
                const Text(
                  'Dados meteorológicos por Open-Meteo.com',
                  style: TextStyle(fontSize: 12),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget info(IconData icone, String rotulo, String valor) {
    return Column(
      children: [
        Icon(icone),
        const SizedBox(height: 4),
        Text(rotulo, style: const TextStyle(fontSize: 12)),
        Text(valor, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}
