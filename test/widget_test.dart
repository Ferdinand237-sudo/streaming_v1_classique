// Test de widget de la version classique.

import 'package:flutter_test/flutter_test.dart';
import 'package:streaming_v1_classique/main.dart';

void main() {
  testWidgets('Accueil puis navigation vers AlbumStreaming', (tester) async {
    await tester.pumpWidget(const MonApplication());
    await tester.pumpAndSettle();

    expect(find.text('Vos émissions en streaming'), findsOneWidget);
    expect(find.text('Match de Foot'), findsOneWidget);

    await tester.tap(find.text('Match de Foot'));
    await tester.pumpAndSettle();

    expect(find.text('Diffusion 1'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Diffusion 5'), 300);
    expect(find.text('Diffusion 5'), findsOneWidget);
  });
}
