import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/auth_provider.dart';
import 'providers/favoritos_provider.dart';
import 'providers/cidades_provider.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'services/banco_local.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await BancoLocal.iniciar();
  runApp(const MeuApp());
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(
          create: (_) {
            final provider = FavoritosProvider();
            provider.carregar(BancoLocal.emailLogado());
            return provider;
          },
        ),
        ChangeNotifierProvider(create: (_) => CidadesProvider()),
      ],
      child: MaterialApp(
        title: 'Clima do Brasil',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1964B7)),
          useMaterial3: true,
        ),
        home: Consumer<AuthProvider>(
          builder: (context, auth, child) {
            return auth.logado ? const HomeScreen() : const LoginScreen();
          },
        ),
      ),
    );
  }
}
