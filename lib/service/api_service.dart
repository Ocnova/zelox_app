import 'dart:convert';

import 'package:zelox_app/model/basket_item.dart';
import 'package:zelox_app/model/clothes_models.dart';
import 'package:http/http.dart' as http;

class ApiService {
  Future<dynamic> getClothes() async {
    try {
      final response = await http.get(
        Uri.parse(
          "https://asos10.p.rapidapi.com/api/v1/getProductList?categoryId=27180&currency=USD&country=US&store=US&languageShort=en&sizeSchema=US&limit=50&offset=0&sort=recommended",
        ),
        headers: {
          "x-rapidapi-key":
              "47b115e373msh43f8f16a35fa800p1436aajsnd25ce03bcf65",
        },
      );
      if (response.statusCode >= 200 && response.statusCode < 300) {
        print("status code ${response.statusCode}");

        final Map<String, dynamic> data = jsonDecode(response.body);
        print("malumot keldi  ${response.statusCode}");

        return GetClothes.fromJson(data);
      } else {
        throw Exception("Elsega tushdi");
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<List<BasketItem>> getBasketItems() async {
    await Future.delayed(Duration(milliseconds: 500));
    return [];
  }
}
