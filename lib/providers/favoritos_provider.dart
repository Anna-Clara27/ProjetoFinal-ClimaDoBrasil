import 'package:flutter/material.dart';

import '../models/cidade.dart';
import '../services/banco_local.dart';
import '../services/clima_service.dart';

class FavoritosProvider extends ChangeNotifier {
  String? _email;
  List<Cidade> favoritos = [];

  // Carrega as cidades favoritas do usuário logado (ou limpa, se não houver).
  void carregar(String? email) {
    _email = email;
    favoritos = email == null ? [] : BancoLocal.listarFavoritos(email);
    notifyListeners();
  }

  // Atualiza a temperatura e o clima das cidades favoritas.
  Future<void> atualizarClima() async {
    if (favoritos.isEmpty) return;

    try {
      await ClimaService.atualizarClima(favoritos);
    } catch (e) {
      // Mantém as cidades mesmo sem conseguir atualizar o clima.
    }

    notifyListeners();
  }

  bool ehFavorito(String id) {
    return favoritos.any((item) => item.id == id);
  }

  Future<void> alternar(Cidade cidade) async {
    if (_email == null) return;

    if (ehFavorito(cidade.id)) {
      favoritos.removeWhere((item) => item.id == cidade.id);
    } else {
      favoritos.add(cidade);
    }

    await BancoLocal.salvarFavoritos(_email!, favoritos);
    notifyListeners();
  }
}
