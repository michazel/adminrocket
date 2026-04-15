import 'package:adminrocket/core/injection/injection.dart';
import 'package:adminrocket/core/network/http_client.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/appt/appt.dart';
import 'dart:convert';

Future<Map<String, dynamic>> getMidtransToken(Appt appt) async {
  final itemDetails = appt.services?.map((svc) {
    final price = svc.price?[appt.car?.size?.toLowerCase()] ?? 0; 
    return {
      'id': svc.id ?? '',
      'price': price,
      'quantity': 1,
      'name': svc.name ?? ''
    };
  }).toList();

  final nameParts = splitName(appt.user?.name);
  final httpClient = getIt<HttpClient>();

  final response = await httpClient.post(  
    Uri.parse('https://asia-southeast2-rocket-14b2c.cloudfunctions.net/createMidtransTransaction'),
    withAuth: false,
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({
      'order_id': appt.id,
      'gross_amount': appt.totalPrice ?? 0,
      'customer_details': {
        'first_name': nameParts['first_name'],
        'last_name': nameParts['last_name'],
        'phone': appt.user?.phone ?? '',
        'email': appt.user?.email ?? ''
      },
      'item_details': itemDetails,
    }),
  );

  if (response.statusCode == 200) {
    return jsonDecode(response.body);
  } else {
    throw Exception('Gagal mengambil token Midtrans');
  }
}
