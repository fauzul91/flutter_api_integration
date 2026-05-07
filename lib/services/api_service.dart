import 'dart:convert';
import 'package:flutter_api_integration/models/product_model.dart';
import 'package:http/http.dart' as http;

class ApiService {
  // Pakai static biar bisa dipanggil langsung tanpa bikin object class-nya
  static Future<List<ProductModel>> fetchProducts() async {
    final url = Uri.parse('https://api.dianeka.web.id/api/products');

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        Map<String, dynamic> body = json.decode(response.body);
        List<dynamic> data = body['data'] ?? [];
        return data.map((product) => ProductModel.fromJson(product)).toList();
      } else {
        throw Exception('Gagal mengambil data produk: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Terjadi kesalahan jaringan: $e');
    }
  }
}