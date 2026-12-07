//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:built_collection/built_collection.dart';
import 'package:inventario_api/src/api_util.dart';
import 'package:inventario_api/src/model/atividade_usuario.dart';
import 'package:inventario_api/src/model/http_validation_error.dart';
import 'package:inventario_api/src/model/registro_auditoria_saida.dart';

class AuditoriaApi {

  final Dio _dio;

  final Serializers _serializers;

  const AuditoriaApi(this._dio, this._serializers);

  /// Consultar
  /// 
  ///
  /// Parameters:
  /// * [empresaId] 
  /// * [salaId] 
  /// * [acao] 
  /// * [usuarioId] 
  /// * [desde] 
  /// * [ate] 
  /// * [limite] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [BuiltList<RegistroAuditoriaSaida>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<RegistroAuditoriaSaida>>> consultarV1AuditoriaGet({ 
    String? empresaId,
    String? salaId,
    String? acao,
    String? usuarioId,
    DateTime? desde,
    DateTime? ate,
    int? limite = 200,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/v1/auditoria';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'HTTPBearer',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      r'empresa_id': encodeQueryParameter(_serializers, empresaId, const FullType(String)),
      r'sala_id': encodeQueryParameter(_serializers, salaId, const FullType(String)),
      r'acao': encodeQueryParameter(_serializers, acao, const FullType(String)),
      r'usuario_id': encodeQueryParameter(_serializers, usuarioId, const FullType(String)),
      r'desde': encodeQueryParameter(_serializers, desde, const FullType(DateTime)),
      r'ate': encodeQueryParameter(_serializers, ate, const FullType(DateTime)),
      if (limite != null) r'limite': encodeQueryParameter(_serializers, limite, const FullType(int)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    BuiltList<RegistroAuditoriaSaida>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(RegistroAuditoriaSaida)]),
      ) as BuiltList<RegistroAuditoriaSaida>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<RegistroAuditoriaSaida>>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Quem Mais Mudou
  /// Quantos registros de alteração cada usuário tem, do maior para o menor. Sem o filtro de ação, entradas no sistema e downloads não contam.
  ///
  /// Parameters:
  /// * [empresaId] 
  /// * [salaId] 
  /// * [acao] 
  /// * [desde] 
  /// * [ate] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [BuiltList<AtividadeUsuario>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<AtividadeUsuario>>> quemMaisMudouV1AuditoriaUsuariosGet({ 
    String? empresaId,
    String? salaId,
    String? acao,
    DateTime? desde,
    DateTime? ate,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/v1/auditoria/usuarios';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'HTTPBearer',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      r'empresa_id': encodeQueryParameter(_serializers, empresaId, const FullType(String)),
      r'sala_id': encodeQueryParameter(_serializers, salaId, const FullType(String)),
      r'acao': encodeQueryParameter(_serializers, acao, const FullType(String)),
      r'desde': encodeQueryParameter(_serializers, desde, const FullType(DateTime)),
      r'ate': encodeQueryParameter(_serializers, ate, const FullType(DateTime)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    BuiltList<AtividadeUsuario>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(AtividadeUsuario)]),
      ) as BuiltList<AtividadeUsuario>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<AtividadeUsuario>>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

}
