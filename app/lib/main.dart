import 'package:flutter/material.dart';

import 'models/company.dart';
import 'services/api_service.dart';

void main() => runApp(const AnalizadorApp());

class AnalizadorApp extends StatelessWidget {
  const AnalizadorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Analizador de empresas',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const SearchScreen(),
    );
  }
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  final _api = ApiService();
  Future<Company>? _future;

  void _search() {
    final ticker = _controller.text.trim();
    if (ticker.isEmpty) return;
    setState(() {
      _future = _api.fetchCompany(ticker);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Analizador de empresas')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  textCapitalization: TextCapitalization.characters,
                  decoration: const InputDecoration(
                    labelText: 'Ticker (ej. NVDA)',
                    border: OutlineInputBorder(),
                  ),
                  onSubmitted: (_) => _search(),
                ),
              ),
              const SizedBox(width: 12),
              FilledButton(onPressed: _search, child: const Text('Analizar')),
            ]),
            const SizedBox(height: 16),
            Expanded(
              child: _future == null
                  ? const Center(child: Text('Escribe un ticker y pulsa Analizar'))
                  : FutureBuilder<Company>(
                      future: _future,
                      builder: (context, snap) {
                        if (snap.connectionState != ConnectionState.done) {
                          return const Center(child: CircularProgressIndicator());
                        }
                        if (snap.hasError) {
                          return Center(child: Text('Error: ${snap.error}'));
                        }
                        return _CompanyView(company: snap.data!);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CompanyView extends StatelessWidget {
  final Company company;
  const _CompanyView({required this.company});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return ListView(children: [
      Text('${company.name} (${company.ticker})', style: text.headlineSmall),
      const SizedBox(height: 4),
      Text('${company.sector} · ${company.price} ${company.currency}'),
      const SizedBox(height: 16),
      Text('Puntuación: ${company.score}/100', style: text.titleMedium),
      LinearProgressIndicator(value: company.score / 100),
      const SizedBox(height: 16),
      Text(company.summary),
      const SizedBox(height: 16),
      Text('Puntos a favor', style: text.titleMedium),
      ...company.strengths.map((s) => ListTile(
            dense: true,
            leading: const Icon(Icons.check_circle, color: Colors.green),
            title: Text(s),
          )),
      Text('Puntos a vigilar', style: text.titleMedium),
      ...company.watchPoints.map((s) => ListTile(
            dense: true,
            leading: const Icon(Icons.warning_amber, color: Colors.orange),
            title: Text(s),
          )),
    ]);
  }
}
