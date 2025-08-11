import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shop_ease_api_demo/model/product_model.dart';

class ProductApi {
  static Future<List<ProductModel>> fetchProducts() async {
    final url = "https://dummyjson.com/products";
    final uri = Uri.parse(url);
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final body = response.body;
      final responseData = jsonDecode(body);
      final products = responseData["products"] as List<dynamic>;
      final productsList =
          products.map((e) {
            return ProductModel.fromJson(e);
          }).toList();
      return productsList;
    } else {
      throw Exception(
        "Failed to load products. Status code: ${response.statusCode}",
      );
    }
  }
}
