import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/violation_model.dart';
import 'hygiene_data_source.dart';

class HygieneDataSourceImpl implements HygieneDataSource {
  final http.Client client;
  final String baseUrl;

  HygieneDataSourceImpl({
    required this.client,
    required this.baseUrl,
  });

  @override
  Future<void> startMonitoring() async {
    final response = await client.post(
      Uri.parse('$baseUrl/start'),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to start hygiene monitoring');
    }
  }

  @override
  Future<void> stopMonitoring() async {
    final response = await client.post(
      Uri.parse('$baseUrl/stop'),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to stop hygiene monitoring');
    }
  }

  @override
  Future<void> refreshMonitoring() async {
    final response = await client.post(
      Uri.parse('$baseUrl/refresh'),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to refresh hygiene monitoring');
    }
  }

  @override
  Future<List<ViolationModel>> getActiveViolations() async {
    final response = await client.get(
      Uri.parse('$baseUrl/violations/active'),
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((json) => ViolationModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load active violations');
    }
  }

  @override
  Future<ViolationModel> getViolationById(String id) async {
    final response = await client.get(
      Uri.parse('$baseUrl/violations/$id'),
    );

    if (response.statusCode == 200) {
      return ViolationModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load violation details');
    }
  }

  @override
  Future<void> reportViolation(ViolationModel violation) async {
    final response = await client.post(
      Uri.parse('$baseUrl/violations'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(violation.toJson()),
    );

    if (response.statusCode != 201) {
      throw Exception('Failed to report violation');
    }
  }

  @override
  Future<void> updateViolationStatus(String id, String status) async {
    final response = await client.patch(
      Uri.parse('$baseUrl/violations/$id/status'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'status': status}),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to update violation status');
    }
  }

  @override
  Future<void> markViolationAsInactive(String id) async {
    final response = await client.patch(
      Uri.parse('$baseUrl/violations/$id/inactive'),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to mark violation as inactive');
    }
  }
} 