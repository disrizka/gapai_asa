import 'dart:convert';

import 'package:gapai_asa/api/api.dart';
import 'package:gapai_asa/model/login_response.dart';
import 'package:gapai_asa/model/profile_model.dart';
import 'package:gapai_asa/model/register_model.dart';
import 'package:http/http.dart' as http;

class AuthService {
  Future<RegisterResponse> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('${Endpoint.baseUrlApi}/api/register?'),
      headers: {'Accept': 'application/json'},
      body: {'name': name, 'email': email, 'password': password},
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return RegisterResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception(
        'Gagal registrasi: ${jsonDecode(response.body)['message']}',
      );
    }
  }

  Future<LoginResponse> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('${Endpoint.baseUrlApi}/api/login?'),
      headers: {'Accept': 'application/json'},
      body: {'email': email, 'password': password},
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return LoginResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception(
        'Gagal registrasi: ${jsonDecode(response.body)['message']}',
      );
    }
  }

  Future<ProfileResponse> getProfile(String? token) async {
    final response = await http.get(
      Uri.parse('${Endpoint.baseUrlApi}/api/profile'),
      headers: {'Accept': 'application/json', 'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      return ProfileResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception(
        "Gagal ambil profil: ${jsonDecode(response.body)['message']}",
      );
    }
  }

  Future<Map<String, dynamic>> checkin({
    required double lat,
    required double lng,
    required String address,
    required String? token,
  }) async {
    final url = Uri.parse('${Endpoint.baseUrlApi}/api/absen/check-in');

    final response = await http.post(
      url,
      headers: {'Accept': 'application/json', 'Authorization': 'Bearer $token'},
      body: ({
        "check_in_lat": "$lat",
        "check_in_lng": "$lng",
        "check_in_location": "$lat, $lng",
        "check_in_address": address,
      }),
    );

    print("STATUS CODE: ${response.statusCode}");
    print("BODY: ${response.body}");

    if (response.statusCode == 200) {
      try {
        return jsonDecode(response.body);
      } catch (e) {
        throw Exception("Format JSON tidak valid: $e");
      }
    } else {
      throw Exception("${jsonDecode(response.body)["message"]}");
    }
  }

  Future<Map<String, dynamic>> checkout({
    required double lat,
    required double lng,
    required String address,
    required String? token,
  }) async {
    final url = Uri.parse('${Endpoint.baseUrlApi}/api/absen/check-out');

    final response = await http.post(
      url,
      headers: {'Accept': 'application/json', 'Authorization': 'Bearer $token'},
      body: ({
        "check_out_lat": "$lat",
        "check_out_lng": "$lng",
        "check_out_location": "$lat, $lng",
        "check_out_address": address,
      }),
    );

    print("STATUS CODE: ${response.statusCode}");
    print("BODY: ${response.body}");

    if (response.statusCode == 200) {
      try {
        return jsonDecode(response.body);
      } catch (e) {
        throw Exception("Format JSON tidak valid: $e");
      }
    } else {
      throw Exception("${jsonDecode(response.body)["message"]}");
    }
  }
}
