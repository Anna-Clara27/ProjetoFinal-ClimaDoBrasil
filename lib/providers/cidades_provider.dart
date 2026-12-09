import 'package:flutter/material.dart';

import '../models/capitais.dart';
import '../models/cidade.dart';
import '../services/clima_service.dart';

class CidadesProvider extends ChangeNotifier {
  List<Cidade> cidades = [];
  bool carregando = false;
  String? erro;

  // Sem termo, mostra as capitais; com termo, busca cidades pelo nome.
  Future<void> carregar([String termo = '']) async {
    carregando = true;
    erro = null;
    notifyListeners();

    try {
      final lista = termo.trim().isEmpty
          ? capitais()
          : await ClimaService.buscarCidades(termo.trim());

      await ClimaService.atualizarClima(lista);
      cidades = lista;
    } catch (e) {
      cidades = [];
      erro = 'Erro ao carregar o clima.';
    }

    carregando = false;
    notifyListeners();
  }
}
