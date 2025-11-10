import 'package:flutter/material.dart';
import '../models/prescricao.dart';
import '../services/medicamento_api_service.dart';

class TelaPrescricao extends StatefulWidget {
  const TelaPrescricao({super.key});

  @override
  State<TelaPrescricao> createState() => _TelaPrescricaoState();
}

class _TelaPrescricaoState extends State<TelaPrescricao> {
  final _controller = TextEditingController();
  final _service = MedicamentoApiServiceBR();

  Prescricao? resultado;
  bool carregando = false;

  Future<void> _buscar() async {
    final termo = _controller.text.trim();
    if (termo.isEmpty) return;

    setState(() {
      carregando = true;
      resultado = null;
    });

    final prescricao = await _service.buscarPrescricao(termo);

    setState(() {
      resultado = prescricao;
      carregando = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Medicamentos (Brasil)"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: "Digite o nome do medicamento (ex: dipirona)",
                prefixIcon: const Icon(Icons.medication),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onSubmitted: (_) => _buscar(),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _buscar,
              child: const Text("Buscar Prescrição"),
            ),
            const SizedBox(height: 16),
            if (carregando)
              const CircularProgressIndicator()
            else if (resultado != null)
              Expanded(
                child: Card(
                  margin: const EdgeInsets.all(8),
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: ListView(
                      children: [
                        Text(
                          resultado!.medicamento,
                          style: const TextStyle(
                              fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal),
                        ),
                        const SizedBox(height: 10),
                        Text("💊 Dose: ${resultado!.dose}", style: const TextStyle(fontSize: 16)),
                        Text("⏱ Duração: ${resultado!.duracao}", style: const TextStyle(fontSize: 16)),
                        const Divider(height: 24),
                        Text("🩺 Prescrito por: ${resultado!.medico}",
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                        const SizedBox(height: 12),
                        const Text("📖 Descrição / Bula:",
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(height: 6),
                        Text(resultado!.descricao, style: const TextStyle(fontSize: 15)),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
