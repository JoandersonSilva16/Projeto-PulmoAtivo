import 'package:dio/dio.dart';
import '../models/medico.dart';

class MedicoApiService {
  final Dio _dio = Dio();

  // API fake pública (GitHub → My JSON Server)
  final String baseUrl =
      "https://my-json-server.typicode.com/JoandersonSilva16/api_fake_crm";

  Future<List<Medico>> buscarMedicos(String termo) async {
    try {
      final response = await _dio.get(
        '$baseUrl/medicos',
        queryParameters: {'q': termo},
        options: Options(responseType: ResponseType.json),
      );

      if (response.statusCode == 200 && response.data is List) {
        return (response.data as List).map((e) => Medico.fromJson(e)).toList();
      }
      return [];
    } catch (e) {
      // ignore: avoid_print
      print("Erro ao buscar médico: $e");
      return [];
    }
  }

  /// Lista todos os médicos para uso em sorteio de prescritor
  Future<List<Medico>> listarTodos() async {
    try {
      final response = await _dio.get('$baseUrl/medicos');
      if (response.statusCode == 200 && response.data is List) {
        return (response.data as List).map((e) => Medico.fromJson(e)).toList();
      }
      return [];
    } catch (e) {
      // ignore: avoid_print
      print("Erro ao listar médicos: $e");
      return [];
    }
  }
}
