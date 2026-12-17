import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/snack.dart';

class SnackRepository {
  static Future<List<Snack>> load() async {
    final String response = await rootBundle.loadString('assets/data/snacks.json');
    final List<dynamic> data = json.decode(response);
    return data.map((json) => Snack.fromJson(json)).toList();
  }
}
