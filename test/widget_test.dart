import 'package:flutter_test/flutter_test.dart';
import 'package:tugas5/main.dart';

void main() {
  testWidgets('menampilkan daftar ramen Joffi Ramen', (tester) async {
    await tester.pumpWidget(const FoodApp());

    expect(find.text('Selamat Datang!'), findsOneWidget);
    expect(find.text('Mala Ramen'), findsOneWidget);
    expect(find.text('Rp 25.400'), findsOneWidget);
  });
}
