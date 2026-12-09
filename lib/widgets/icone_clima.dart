import 'package:flutter/material.dart';

import '../utils/clima.dart';

class IconeClima extends StatelessWidget {
  final int? codigo;
  final double tamanho;

  const IconeClima({super.key, required this.codigo, this.tamanho = 32});

  @override
  Widget build(BuildContext context) {
    if (codigo == null) {
      return Icon(Icons.help_outline, size: tamanho, color: Colors.grey);
    }

    return Icon(
      iconeClima(codigo!),
      size: tamanho,
      color: corClima(codigo!),
    );
  }
}
