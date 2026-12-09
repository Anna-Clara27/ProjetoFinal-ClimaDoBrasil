import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';

import '../models/user.dart';
import '../services/banco_local.dart';

class AuthProvider extends ChangeNotifier {
  Usuario? usuario;

  AuthProvider() {
    final email = BancoLocal.emailLogado();
    if (email != null) {
      usuario = BancoLocal.buscarUsuario(email);
    }
  }

  bool get logado => usuario != null;

  String _gerarHash(String senha) {
    return sha256.convert(utf8.encode(senha)).toString();
  }

  // Retorna null em caso de sucesso, ou a mensagem de erro.
  Future<String?> cadastrar(String nome, String email, String senha) async {
    final emailLimpo = email.trim().toLowerCase();

    if (BancoLocal.buscarUsuario(emailLimpo) != null) {
      return 'Este e-mail já está cadastrado.';
    }

    final novo = Usuario(
      nome: nome.trim(),
      email: emailLimpo,
      senhaHash: _gerarHash(senha),
    );

    await BancoLocal.salvarUsuario(novo);
    await BancoLocal.salvarSessao(novo.email);
    usuario = novo;
    notifyListeners();
    return null;
  }

  Future<String?> entrar(String email, String senha) async {
    final emailLimpo = email.trim().toLowerCase();
    final encontrado = BancoLocal.buscarUsuario(emailLimpo);

    if (encontrado == null || encontrado.senhaHash != _gerarHash(senha)) {
      return 'E-mail ou senha inválidos.';
    }

    await BancoLocal.salvarSessao(encontrado.email);
    usuario = encontrado;
    notifyListeners();
    return null;
  }

  Future<void> sair() async {
    await BancoLocal.limparSessao();
    usuario = null;
    notifyListeners();
  }
}
