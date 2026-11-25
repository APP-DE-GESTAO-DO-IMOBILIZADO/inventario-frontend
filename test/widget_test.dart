import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:inventario/main.dart';

void main() {
  testWidgets('abre na tela inicial e avisa quando falta a URL da API', (
    tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: AppInventario()));
    await tester.pumpAndSettle();

    expect(find.text('Inventário Patrimonial'), findsOneWidget);
    expect(find.textContaining('Não configurado'), findsOneWidget);
  });
}
