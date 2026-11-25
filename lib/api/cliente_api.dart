import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:inventario_api/inventario_api.dart';

import '../config/ambiente.dart';

/// Cliente da API gerado pelo openapi-generator (packages/inventario_api).
///
/// O login e a renovação de token (etapa 2) entram aqui, como um interceptor
/// único do dio.
final clienteApiProvider = Provider<InventarioApi>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: Ambiente.apiUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 60),
    ),
  );
  ref.onDispose(dio.close);
  return InventarioApi(dio: dio, interceptors: const []);
});
