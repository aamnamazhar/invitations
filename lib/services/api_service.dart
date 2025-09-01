import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/template.dart';
import '../models/template_details.dart';

class ApiService {
  static const baseUrl = "http://134.209.195.127";

  static Future<List<Category>> fetchCategories() async {
    final response = await http
        .get(Uri.parse("$baseUrl/json/invitations.json"))
        .timeout(const Duration(seconds: 10));

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => Category.fromJson(e)).toList();
    } else {
      throw Exception("Server error: ${response.statusCode}");
    }
  }

  static Future<List<Template>> fetchTemplates(String url) async {
    final response =
        await http.get(Uri.parse(url)).timeout(const Duration(seconds: 10));

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => Template.fromJson(e)).toList();
    } else {
      throw Exception("Server error: ${response.statusCode}");
    }
  }

  static Future<TemplateDetail> fetchTemplateDetail(String jsonLink) async {
    final response =
        await http.get(Uri.parse(jsonLink)).timeout(const Duration(seconds: 10));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      return TemplateDetail.fromJson(data);
    } else {
      throw Exception("Server error: ${response.statusCode}");
    }
  }
}
