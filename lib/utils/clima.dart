import 'package:flutter/material.dart';

// Códigos de clima padrão WMO usados pela Open-Meteo.
String descricaoClima(int codigo) {
  return switch (codigo) {
    0 => 'Céu limpo',
    1 => 'Predominantemente limpo',
    2 => 'Parcialmente nublado',
    3 => 'Nublado',
    45 || 48 => 'Neblina',
    51 || 53 || 55 => 'Garoa',
    56 || 57 => 'Garoa congelante',
    61 => 'Chuva fraca',
    63 => 'Chuva moderada',
    65 => 'Chuva forte',
    66 || 67 => 'Chuva congelante',
    71 || 73 || 75 => 'Neve',
    77 => 'Grãos de neve',
    80 || 81 || 82 => 'Pancadas de chuva',
    85 || 86 => 'Pancadas de neve',
    95 => 'Trovoada',
    96 || 99 => 'Trovoada com granizo',
    _ => 'Indisponível',
  };
}

IconData iconeClima(int codigo) {
  return switch (codigo) {
    0 || 1 => Icons.wb_sunny,
    2 => Icons.wb_cloudy,
    3 => Icons.cloud,
    45 || 48 => Icons.foggy,
    51 || 53 || 55 || 56 || 57 => Icons.grain,
    61 || 63 || 65 || 66 || 67 || 80 || 81 || 82 => Icons.umbrella,
    71 || 73 || 75 || 77 || 85 || 86 => Icons.ac_unit,
    95 || 96 || 99 => Icons.thunderstorm,
    _ => Icons.help_outline,
  };
}

Color corClima(int codigo) {
  return switch (codigo) {
    0 || 1 => Colors.orange,
    2 || 3 || 45 || 48 => Colors.blueGrey,
    71 || 73 || 75 || 77 || 85 || 86 => Colors.lightBlue,
    95 || 96 || 99 => Colors.deepPurple,
    _ => Colors.blue,
  };
}
