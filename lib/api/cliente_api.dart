import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:inventario_api/inventario_api.dart';

import '../auth/sessao.dart';
import '../config/ambiente.dart';
import 'interceptor_auth.dart';

Dio _novoDio() => Dio(
  BaseOptions(
    baseUrl: Ambiente.apiUrl,
    connectTimeout: const Duration(seconds: 10),
    sendTimeout: const Duration(seconds: 120),
    receiveTimeout: const Duration(seconds: 60),
  ),
);

/// Dio "cru", sem token: usado no login, na renovação e para repetir chamadas.
final dioSemLoginProvider = Provider<Dio>((ref) {
  final dio = _novoDio();
  ref.onDispose(dio.close);
  return dio;
});

/// Cliente gerado, sem token (login e renovação).
final apiSemLoginProvider = Provider<InventarioApi>((ref) {
  return InventarioApi(
    dio: ref.watch(dioSemLoginProvider),
    interceptors: const [],
  );
});

/// Dio com o token e a renovação automática. Use para tudo que exige login.
final dioProvider = Provider<Dio>((ref) {
  final dio = _novoDio();
  dio.interceptors.add(
    InterceptorAuth(
      sessao: () => ref.read(sessaoProvider.notifier),
      dioSemLogin: ref.watch(dioSemLoginProvider),
    ),
  );
  ref.onDispose(dio.close);
  return dio;
});

/// Cliente da API gerado pelo openapi-generator (packages/inventario_api).
final clienteApiProvider = Provider<InventarioApi>((ref) {
  return InventarioApi(dio: ref.watch(dioProvider), interceptors: const []);
});
