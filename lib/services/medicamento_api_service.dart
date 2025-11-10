import 'dart:math';
import 'package:dio/dio.dart';
import '../models/prescricao.dart';
import '../models/medico.dart';
import 'medico_api_service.dart';

class MedicamentoApiServiceBR {
  final Dio _dio = Dio();

  final String apiMedicamentos = "https://bula.vercel.app/pesquisar";
  final MedicoApiService _medicoApi = MedicoApiService();

  Future<Prescricao> buscarPrescricao(String termo) async {
    try {
      // médicos da API fake (para exibir quem prescreveu)
      final medicos = await _medicoApi.listarTodos();
      final medicoSelecionado = (medicos.isNotEmpty)
          ? medicos[Random().nextInt(medicos.length)]
          : Medico(id: 0, nome: "Médico não identificado", crm: "");

      // busca medicamento na API brasileira
      final response = await _dio.get(
        apiMedicamentos,
        queryParameters: {'nome': termo, 'pagina': 1},
        options: Options(responseType: ResponseType.json),
      );

      String nomeMed = termo;
      String descricao = "Não foi possível obter a bula.";
      if (response.statusCode == 200 &&
          response.data is Map &&
          response.data['data'] is List) {
        final resultados = response.data['data'] as List;
        if (resultados.isNotEmpty) {
          final med = resultados[0];
          nomeMed = (med['nomeMedicamento'] ?? termo).toString();
          descricao = (med['descricao'] ?? "Sem descrição disponível.").toString();
        }
      }

      // simulação simples de posologia
      final dose = "1 comprimido a cada 6 horas";
      final duracao = "por 5 dias";

      return Prescricao(
        medicamento: nomeMed,
        descricao: descricao,
        dose: dose,
        duracao: duracao,
        medico: medicoSelecionado.nome,
      );
    } catch (e) {
      // ignore: avoid_print
      print("Erro ao buscar medicamento BR: $e");
      return Prescricao(
        medicamento: termo,
        descricao: "Erro ao conectar à API brasileira.",
        dose: "500mg a cada 8 horas",
        duracao: "por 3 dias",
        medico: "Médico não identificado",
      );
    }
  }
}
