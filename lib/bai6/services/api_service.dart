import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  static const String baseUrl = "https://fakestoreapi.com/products";

  static Future<List<Product>> getProducts() async {
    final res = await http.get(Uri.parse(baseUrl));
    final List data = jsonDecode(res.body);
    return data.map((e) => Product.fromJson(e)).toList();
  }

  static Future<List<Product>> getProductsByCategory(String category) async {
    if (category == "all") return getProducts();

    final res =
        await http.get(Uri.parse("$baseUrl/category/$category"));
    final List data = jsonDecode(res.body);
    return data.map((e) => Product.fromJson(e)).toList();
  }
}
