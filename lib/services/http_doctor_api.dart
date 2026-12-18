import 'dart:convert';

import 'package:http/http.dart' as http;

import '../contract/services.dart';
import '../models/doctor.dart';

class HttpDoctorApi implements DoctorApi {

  HttpDoctorApi({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  @override
  Future<List<Doctor>> fetchDoctors() async {
    final response = await _client.get(
      Uri.parse('https://api.npoint.io/d5efefdc4ac87721263d'),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to load doctors (status ${response.statusCode})');
    }
    final list = jsonDecode(response.body) as List;
    return list
        .map((item) => Doctor.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}