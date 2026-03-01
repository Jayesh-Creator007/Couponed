import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/coupon_model.dart';

class ApiService {
  static const String baseUrl =
    "http://localhost:5000/api/coupons";

  static Future<List<Coupon>> fetchCoupons() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      List couponsJson = data['data'];

      return couponsJson
          .map((json) => Coupon.fromJson(json))
          .toList();
    } else {
      throw Exception("Failed to load coupons");
    }
  }
}
