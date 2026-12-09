import 'dart:convert';

import 'package:hive_flutter/hive_flutter.dart';

import '../models/cidade.dart';
import '../models/user.dart';

class BancoLocal {
  static const String _usuarios = 'usuarios';
  static const String _sessao = 'sessao';
  static const String _favoritos = 'favoritos_cidades';

  static Future<void> iniciar() async {
    await Hive.initFlutter();
    await Hive.openBox(_usuarios);
    await Hive.openBox(_sessao);
    await Hive.openBox(_favoritos);
  }

  // Usuários

  static Usuario? buscarUsuario(String email) {
    final dados = Hive.box(_usuarios).get(email);
    if (dados == null) return null;
    return Usuario.fromJson(json.decode(dados));
  }

  static Future<void> salvarUsuario(Usuario usuario) async {
    await Hive.box(_usuarios).put(usuario.email, json.encode(usuario.toJson()));
  }

  // Sessão

  static String? emailLogado() {
    return Hive.box(_sessao).get('email');
  }

  static Future<void> salvarSessao(String email) async {
    await Hive.box(_sessao).put('email', email);
  }

  static Future<void> limparSessao() async {
    await Hive.box(_sessao).delete('email');
  }

  // Favoritos (um registro por usuário)

  static List<Cidade> listarFavoritos(String email) {
    final dados = Hive.box(_favoritos).get(email);
    if (dados == null) return [];
    final List lista = json.decode(dados);
    return lista.map((item) => Cidade.fromJson(item)).toList();
  }

  static Future<void> salvarFavoritos(
    String email,
    List<Cidade> favoritos,
  ) async {
    final lista = favoritos.map((item) => item.toJson()).toList();
    await Hive.box(_favoritos).put(email, json.encode(lista));
  }
}
