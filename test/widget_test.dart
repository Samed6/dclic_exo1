// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:streaming_exo1/main.dart';

void main() {
  testWidgets('accueil puis page de détails', (tester) async {
    // taille d'un téléphone
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MonApplication());

    expect(find.text('Vos émissions en streaming'), findsOneWidget);
    expect(find.byType(IdentificationStreaming), findsNWidgets(6));

    await tester.tap(find.text('Documentaires'));
    await tester.pumpAndSettle();

    expect(find.byType(AlbumStreaming), findsOneWidget);
    // les lignes en bas de l'écran ne sont pas encore construites
    expect(find.byIcon(Icons.volume_up), findsWidgets);
  });
}
