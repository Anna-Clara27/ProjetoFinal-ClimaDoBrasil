import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/cidade.dart';
import '../providers/favoritos_provider.dart';
import '../screens/cidade_screen.dart';
import '../utils/clima.dart';
import 'icone_clima.dart';

class CidadeCard extends StatelessWidget {
  final Cidade cidade;

  const CidadeCard({super.key, required this.cidade});

  @override
  Widget build(BuildContext context) {
    final favoritos = context.watch<FavoritosProvider>();
    final favorito = favoritos.ehFavorito(cidade.id);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CidadeScreen(cidade: cidade),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 4, 12),
          child: Row(
            children: [
              IconeClima(codigo: cidade.codigo, tamanho: 40),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      cidade.estado.isEmpty
                          ? cidade.nome
                          : '${cidade.nome} - ${cidade.estado}',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      cidade.codigo == null
                          ? ''
                          : descricaoClima(cidade.codigo!),
                    ),
                  ],
                ),
              ),
              Text(
                cidade.temperatura == null
                    ? '--'
                    : '${cidade.temperatura!.round()}°C',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: () => favoritos.alternar(cidade),
                icon: Icon(
                  favorito ? Icons.favorite : Icons.favorite_border,
                  color: favorito ? Colors.red : null,
                ),
                tooltip: favorito ? 'Remover dos favoritos' : 'Favoritar',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
