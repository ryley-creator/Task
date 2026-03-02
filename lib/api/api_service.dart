import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:order_task/exceptions/api_exception.dart';
import 'package:order_task/models/order.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static const baseUrl = 'https://69a55707885dcb6bd6a8023b.mockapi.io/api/v1';

  Future<Order> createOrder({required int userId, required int serviceId}) async {
    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/orders'),
            body: jsonEncode({'userId': userId, 'serviceId': serviceId}),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(Duration(seconds: 10));
      if (response.statusCode == 200 || response.statusCode == 201) {
        return Order.fromJson(jsonDecode(response.body));
      } else {
        final data = jsonDecode(response.body);
        throw ApiException(data['error'] ?? 'Unknown server error');
      }
    } on TimeoutException {
      throw ApiException('Request timeout. Please try again');
    } on SocketException {
      throw ApiException('No internet connection');
    } catch (error) {
      throw ApiException('Unexpected error: $error');
    }
  }
}
