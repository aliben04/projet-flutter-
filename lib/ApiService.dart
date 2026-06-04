import 'dart:convert';
import 'package:food_app/meal.dart';
import 'package:http/http.dart' as http;

class Apiservice {
  static const String base_uri = "https://69e0e78529c070e6597c3fd2.mockapi.io";

  static Future<List<Meal>> getAllMeals() async {
    final url = Uri.parse('$base_uri/meals');
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final List<dynamic> mealsJson = jsonDecode(response.body);
      return mealsJson.map((json) => Meal.fromJson(json)).toList();
    } else {
      throw Exception('Échec du chargement des meals: ${response.statusCode}');
    }
  }
}


