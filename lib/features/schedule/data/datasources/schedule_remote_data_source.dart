import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:smart_eye/core/error/exceptions.dart';
import 'package:smart_eye/features/schedule/data/models/schedule_model.dart';

abstract class ScheduleRemoteDataSource {
  Future<List<ScheduleModel>> getSchedules(String staffId);
  Future<ScheduleModel> addSchedule(ScheduleModel schedule);
  Future<ScheduleModel> updateSchedule(ScheduleModel schedule);
  Future<void> deleteSchedule(String scheduleId);
}

class ScheduleRemoteDataSourceImpl implements ScheduleRemoteDataSource {
  final http.Client client;
  final String baseUrl;

  ScheduleRemoteDataSourceImpl({
    required this.client,
    required this.baseUrl,
  });

  @override
  Future<List<ScheduleModel>> getSchedules(String staffId) async {
    final response = await client.get(
      Uri.parse('$baseUrl/schedules?staffId=$staffId'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((json) => ScheduleModel.fromJson(json)).toList();
    } else {
      throw ServerException('فشل في جلب قائمة الجداول');
    }
  }

  @override
  Future<ScheduleModel> addSchedule(ScheduleModel schedule) async {
    final response = await client.post(
      Uri.parse('$baseUrl/schedules'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(schedule.toJson()),
    );

    if (response.statusCode == 201) {
      return ScheduleModel.fromJson(json.decode(response.body));
    } else {
      throw ServerException('فشل في إضافة الجدول');
    }
  }

  @override
  Future<ScheduleModel> updateSchedule(ScheduleModel schedule) async {
    final response = await client.put(
      Uri.parse('$baseUrl/schedules/${schedule.id}'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(schedule.toJson()),
    );

    if (response.statusCode == 200) {
      return ScheduleModel.fromJson(json.decode(response.body));
    } else {
      throw ServerException('فشل في تحديث الجدول');
    }
  }

  @override
  Future<void> deleteSchedule(String scheduleId) async {
    final response = await client.delete(
      Uri.parse('$baseUrl/schedules/$scheduleId'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode != 204) {
      throw ServerException('فشل في حذف الجدول');
    }
  }
} 