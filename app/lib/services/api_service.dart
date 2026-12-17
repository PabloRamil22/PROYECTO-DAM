import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../models/company.dart';

class ApiService {
  /// Dirección del backend según dónde se ejecute la app:
  /// - Chrome / Windows: localhost
  /// - Emulador Android: 10.0.2.2 (es el PC visto desde el emulador)
  /// - Móvil real: pon aquí la IP del PC en tu red (ej. 192.168.1.20)
  static String get baseUrl {
    if (kIsWeb) return 'http://localhost:8080';
    if (defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:8080';
    }
    return 'http://localhost:8080';
  }

  Future<Company> fetchCompany(String ticker) async {
    final uri = Uri.parse('$baseUrl/api/companies/${Uri.encodeComponent(ticker)}');
    final response = await http.get(uri).timeout(const Duration(seconds: 10));
    if (response.statusCode != 200) {
      throw Exception('Error ${response.statusCode} al consultar $ticker');
    }
    return Company.fromJson(jsonDecode(utf8.decode(response.bodyBytes)));
  }
}
