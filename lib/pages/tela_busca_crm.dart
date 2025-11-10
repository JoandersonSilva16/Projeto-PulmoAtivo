import 'package:flutter/material.dart';
import '../models/medico.dart';
import '../services/medico_api_service.dart';

class TelaBuscaCrm extends StatefulWidget {
  const TelaBuscaCrm({super.key});

  @override
  State<TelaBuscaCrm> createState() => _TelaBuscaCrmState();
}

class _TelaBuscaCrmState extends State<TelaBuscaCrm> {
  final _controller = TextEditingController();
  final _api = MedicoApiService();

  List<Medico> resultados = [];
  bool carregando = false;

  Future<void> _buscar() async {
    final termo = _controller.text.trim();
    if (termo.isEmpty) return;

    setState(() => carregando = true);
    final lista = await _api.buscarMedicos(termo);
    setState(() {
      resultados = lista;
      carregando = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Consulta de Médicos (CRM)"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: "Digite o nome ou CRM",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onSubmitted: (_) => _buscar(),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _buscar,
              child: const Text("Buscar"),
            ),
            const SizedBox(height: 16),
            if (carregando)
              const CircularProgressIndicator()
            else
              Expanded(
                child: ListView.builder(
                  itemCount: resultados.length,
                  itemBuilder: (_, i) {
                    final m = resultados[i];
                    return Card(
                      child: ListTile(
                        leading: const Icon(Icons.person),
                        title: Text(m.nome),
                        subtitle: Text("CRM: ${m.crm}"),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
