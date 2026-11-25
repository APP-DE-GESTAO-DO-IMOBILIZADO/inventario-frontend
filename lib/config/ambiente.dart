/// Configuração que vem de fora do código, por `--dart-define`.
///
/// Exemplo: `flutter run --dart-define=API_URL=http://192.168.0.10:8000`
/// (ou `--dart-define-from-file=ambiente.json`, arquivo que fica fora do git).
class Ambiente {
  const Ambiente._();

  /// Endereço do backend, sem o `/v1` e sem barra no final.
  static const String apiUrl = String.fromEnvironment('API_URL');

  static bool get apiConfigurada => apiUrl.isNotEmpty;
}
