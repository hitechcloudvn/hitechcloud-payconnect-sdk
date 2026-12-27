// Example: credentials come from HITECHCLOUD_PAYCONNECT_KEY / HITECHCLOUD_PAYCONNECT_SECRET.
// Run: dart run example/example.dart
import 'package:hitechcloud_payconnect/hitechcloud_payconnect.dart';

Future<void> main() async {
  final client = Payconnect();
  try {
    final result = await client.transactions.listTransactions();
    print(result);
  } on ApiException catch (e) {
    print('HTTP ${e.status} ${e.code ?? ''}: ${e.message}');
  } finally {
    client.close();
  }
}
