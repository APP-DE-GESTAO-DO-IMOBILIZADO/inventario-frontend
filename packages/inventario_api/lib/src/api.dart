//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:dio/dio.dart';
import 'package:built_value/serializer.dart';
import 'package:inventario_api/src/serializers.dart';
import 'package:inventario_api/src/auth/api_key_auth.dart';
import 'package:inventario_api/src/auth/basic_auth.dart';
import 'package:inventario_api/src/auth/bearer_auth.dart';
import 'package:inventario_api/src/auth/oauth.dart';
import 'package:inventario_api/src/api/auditoria_api.dart';
import 'package:inventario_api/src/api/autenticao_api.dart';
import 'package:inventario_api/src/api/cadastro_api.dart';
import 'package:inventario_api/src/api/campo_api.dart';
import 'package:inventario_api/src/api/fotos_api.dart';
import 'package:inventario_api/src/api/ia_api.dart';
import 'package:inventario_api/src/api/infra_api.dart';
import 'package:inventario_api/src/api/inventrios_api.dart';
import 'package:inventario_api/src/api/usurios_api.dart';

class InventarioApi {
  static const String basePath = r'http://localhost';

  final Dio dio;
  final Serializers serializers;

  InventarioApi({
    Dio? dio,
    Serializers? serializers,
    String? basePathOverride,
    List<Interceptor>? interceptors,
  })  : this.serializers = serializers ?? standardSerializers,
        this.dio = dio ??
            Dio(BaseOptions(
              baseUrl: basePathOverride ?? basePath,
              connectTimeout: const Duration(milliseconds: 5000),
              receiveTimeout: const Duration(milliseconds: 3000),
            )) {
    if (interceptors == null) {
      this.dio.interceptors.addAll([
        OAuthInterceptor(),
        BasicAuthInterceptor(),
        BearerAuthInterceptor(),
        ApiKeyAuthInterceptor(),
      ]);
    } else {
      this.dio.interceptors.addAll(interceptors);
    }
  }

  void setOAuthToken(String name, String token) {
    if (this.dio.interceptors.any((i) => i is OAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is OAuthInterceptor) as OAuthInterceptor).tokens[name] = token;
    }
  }

  void setBearerAuth(String name, String token) {
    if (this.dio.interceptors.any((i) => i is BearerAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is BearerAuthInterceptor) as BearerAuthInterceptor).tokens[name] = token;
    }
  }

  void setBasicAuth(String name, String username, String password) {
    if (this.dio.interceptors.any((i) => i is BasicAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is BasicAuthInterceptor) as BasicAuthInterceptor).authInfo[name] = BasicAuthInfo(username, password);
    }
  }

  void setApiKey(String name, String apiKey) {
    if (this.dio.interceptors.any((i) => i is ApiKeyAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((element) => element is ApiKeyAuthInterceptor) as ApiKeyAuthInterceptor).apiKeys[name] = apiKey;
    }
  }

  /// Get AuditoriaApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  AuditoriaApi getAuditoriaApi() {
    return AuditoriaApi(dio, serializers);
  }

  /// Get AutenticaoApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  AutenticaoApi getAutenticaoApi() {
    return AutenticaoApi(dio, serializers);
  }

  /// Get CadastroApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  CadastroApi getCadastroApi() {
    return CadastroApi(dio, serializers);
  }

  /// Get CampoApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  CampoApi getCampoApi() {
    return CampoApi(dio, serializers);
  }

  /// Get FotosApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  FotosApi getFotosApi() {
    return FotosApi(dio, serializers);
  }

  /// Get IaApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  IaApi getIaApi() {
    return IaApi(dio, serializers);
  }

  /// Get InfraApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  InfraApi getInfraApi() {
    return InfraApi(dio, serializers);
  }

  /// Get InventriosApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  InventriosApi getInventriosApi() {
    return InventriosApi(dio, serializers);
  }

  /// Get UsuriosApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  UsuriosApi getUsuriosApi() {
    return UsuriosApi(dio, serializers);
  }
}
