import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../providers/cidades_provider.dart';
import '../providers/favoritos_provider.dart';
import '../widgets/cidade_card.dart';
import 'favoritos_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController buscaController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CidadesProvider>().carregar();
    });
  }

  Future<void> sair() async {
    final auth = context.read<AuthProvider>();
    final favoritos = context.read<FavoritosProvider>();

    favoritos.carregar(null);
    await auth.sair();
  }

  @override
  void dispose() {
    buscaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final cidades = context.watch<CidadesProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text('Olá, ${auth.usuario?.nome ?? ''}'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FavoritosScreen(),
                ),
              );
            },
            icon: const Icon(Icons.favorite),
            tooltip: 'Favoritos',
          ),
          IconButton(
            onPressed: sair,
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: buscaController,
              textInputAction: TextInputAction.search,
              onSubmitted: (valor) => cidades.carregar(valor),
              decoration: InputDecoration(
                hintText: 'Buscar cidade',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  onPressed: () {
                    buscaController.clear();
                    cidades.carregar();
                  },
                  icon: const Icon(Icons.clear),
                  tooltip: 'Limpar',
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
          ),
          Expanded(child: corpo(cidades)),
          const Padding(
            padding: EdgeInsets.all(8),
            child: Text(
              'Dados meteorológicos por Open-Meteo.com',
              style: TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget corpo(CidadesProvider cidades) {
    if (cidades.carregando) {
      return const Center(child: CircularProgressIndicator());
    }

    if (cidades.erro != null) {
      return Center(child: Text(cidades.erro!));
    }

    if (cidades.cidades.isEmpty) {
      return const Center(child: Text('Nenhuma cidade encontrada.'));
    }

    return ListView.builder(
      itemCount: cidades.cidades.length,
      itemBuilder: (context, index) {
        return CidadeCard(cidade: cidades.cidades[index]);
      },
    );
  }
}
