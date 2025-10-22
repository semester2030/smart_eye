import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../domain/entities/camera_entity.dart';
import '../models/camera_model.dart';
import 'camera_data_source.dart';

class CameraDataSourceImpl implements CameraDataSource {
  final http.Client client;
  final String baseUrl;

  CameraDataSourceImpl({
    required this.client,
    required this.baseUrl,
  });

  @override
  Future<List<CameraSchedule>> getCameraSchedules() async {
    final response = await client.get(
      Uri.parse('$baseUrl/schedules'),
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((json) => CameraScheduleModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load camera schedules');
    }
  }

  @override
  Future<void> addCameraSchedule(CameraScheduleModel schedule) async {
    final response = await client.post(
      Uri.parse('$baseUrl/schedules'),
      body: json.encode(schedule.toJson()),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode != 201) {
      throw Exception('Failed to add camera schedule');
    }
  }

  @override
  Future<void> updateCameraSchedule(CameraScheduleModel schedule) async {
    final response = await client.put(
      Uri.parse('$baseUrl/schedules/${schedule.id}'),
      body: json.encode(schedule.toJson()),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to update camera schedule');
    }
  }

  @override
  Future<void> deleteCameraSchedule(String scheduleId) async {
    final response = await client.delete(
      Uri.parse('$baseUrl/schedules/$scheduleId'),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to delete camera schedule');
    }
  }

  @override
  Future<void> startRecording() async {
    final response = await client.post(
      Uri.parse('$baseUrl/recording/start'),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to start recording');
    }
  }

  @override
  Future<void> stopRecording() async {
    final response = await client.post(
      Uri.parse('$baseUrl/recording/stop'),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to stop recording');
    }
  }
} 