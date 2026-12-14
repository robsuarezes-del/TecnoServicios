import 'package:app_ecotec/consult_request_screen.dart';
import 'package:app_ecotec/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('El inicio presenta el menu de SuarezNet', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('SuarezNet'), findsOneWidget);
    expect(find.text('Solicitar soporte técnico'), findsOneWidget);
    expect(find.text('Consultar mi solicitud'), findsOneWidget);
  });

  testWidgets('La consulta requiere un numero de solicitud', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    final acceso = find.text('Consultar mi solicitud');
    await tester.ensureVisible(acceso);
    await tester.tap(acceso);
    await tester.pumpAndSettle();

    expect(find.byType(ConsultRequestScreen), findsOneWidget);
    final consultar = find.text('Consultar solicitud');
    await tester.ensureVisible(consultar);
    await tester.tap(consultar);
    await tester.pumpAndSettle();

    expect(find.text('Ingresa el número de tu solicitud.'), findsOneWidget);
  });
}
