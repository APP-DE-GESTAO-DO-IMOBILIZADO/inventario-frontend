import 'package:dio/dio.dart';

import '../auth/sessao.dart';

/// Único ponto que coloca o token nas chamadas e cuida da renovação.
///
/// - Antes de cada chamada: se o token de acesso está para vencer, renova.
/// - Resposta 401: renova e repete a chamada uma vez.
/// A renovação em si tem trava em [Sessao.renovar]: nunca há duas em paralelo.
class InterceptorAuth extends QueuedInterceptor {
  InterceptorAuth({required this.sessao, required this.dioSemLogin});

  final Sessao Function() sessao;

  /// Dio sem este interceptor, para repetir a chamada sem entrar em laço.
  final Dio dioSemLogin;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final s = sessao();
    if (s.acessoPertoDeVencer) await s.renovar();
    final token = s.tokenAcesso;
    if (token != null) options.headers['Authorization'] = 'Bearer $token';
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode != 401) return handler.next(err);

    final s = sessao();
    final pedido = err.requestOptions;
    final usado = pedido.headers['Authorization'];
    final atual = s.tokenAcesso == null ? null : 'Bearer ${s.tokenAcesso}';

    // Se o token já mudou enquanto esta chamada estava no ar, outra chamada
    // renovou: basta repetir com o novo.
    final jaRenovado = atual != null && atual != usado;
    if (!jaRenovado && !await s.renovar()) return handler.next(err);

    try {
      pedido.headers['Authorization'] = 'Bearer ${s.tokenAcesso}';
      final corpo = pedido.data;
      if (corpo is FormData) pedido.data = corpo.clone();
      handler.resolve(await dioSemLogin.fetch<dynamic>(pedido));
    } on DioException catch (e) {
      handler.next(e);
    }
  }
}
