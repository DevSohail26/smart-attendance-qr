import 'package:flutter_test/flutter_test.dart';
import 'package:smart_attendance_qr/main.dart';

void main() {
  testWidgets('Smart Attendance QR app loads with its title', (tester) async {
    await tester.pumpWidget(const SmartAttendanceQrApp());
    expect(find.text('Smart Attendance QR'), findsWidgets);
  });
}
