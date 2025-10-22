import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:smart_eye/core/error/exceptions.dart';
import 'package:smart_eye/features/staff/data/models/staff_model.dart';

abstract class StaffRemoteDataSource {
  Future<List<StaffModel>> getStaffList();
  Future<StaffModel> getStaffById(String id);
  Future<StaffModel> addStaff(StaffModel staff);
  Future<StaffModel> updateStaff(StaffModel staff);
  Future<void> deleteStaff(String id);
  Future<StaffModel> updateStaffPerformance(String id, Map<String, dynamic> performance);
  Future<StaffModel> updateStaffSchedule(String id, Map<String, dynamic> schedule);
}

class StaffRemoteDataSourceImpl implements StaffRemoteDataSource {
  final http.Client client;
  final String baseUrl;

  StaffRemoteDataSourceImpl({
    required this.client,
    required this.baseUrl,
  });

  // Temporary mock data
  final List<StaffModel> mockStaff = [
    StaffModel(
      id: '1',
      name: 'أحمد محمد',
      position: 'مدير',
      department: 'الإدارة',
      imageUrl: '',
      email: 'ahmed@example.com',
      phone: '0123456789',
      isActive: true,
      joinDate: DateTime(2023, 1, 1),
      supervisorName: 'مدير عام',
      performance: {
        'rating': 4.5,
        'attendance': 98,
        'tasks_completed': 150
      },
      schedule: {
        'shift': 'morning',
        'working_days': ['Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday']
      },
    ),
    StaffModel(
      id: '2',
      name: 'سارة أحمد',
      position: 'محاسب',
      department: 'المالية',
      imageUrl: '',
      email: 'sara@example.com',
      phone: '0123456788',
      isActive: true,
      joinDate: DateTime(2023, 3, 15),
      supervisorName: 'مدير المالية',
      performance: {
        'rating': 4.2,
        'attendance': 95,
        'tasks_completed': 120
      },
      schedule: {
        'shift': 'morning',
        'working_days': ['Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday']
      },
    ),
  ];

  @override
  Future<List<StaffModel>> getStaffList() async {
    try {
      // For development, return mock data
      return Future.delayed(const Duration(milliseconds: 500), () => mockStaff);
      
      // TODO: Uncomment when API is ready
      /*final response = await client.get(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((json) => StaffModel.fromJson(json)).toList();
      } else {
        throw ServerException('فشل في جلب قائمة الموظفين');
      }*/
    } catch (e) {
      throw ServerException('حدث خطأ أثناء جلب قائمة الموظفين: ${e.toString()}');
    }
  }

  @override
  Future<StaffModel> getStaffById(String id) async {
    final response = await client.get(
      Uri.parse('$baseUrl/$id'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      return StaffModel.fromJson(json.decode(response.body));
    } else {
      throw ServerException('فشل في جلب بيانات الموظف');
    }
  }

  @override
  Future<StaffModel> addStaff(StaffModel staff) async {
    final response = await client.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(staff.toJson()),
    );

    if (response.statusCode == 201) {
      return StaffModel.fromJson(json.decode(response.body));
    } else {
      throw ServerException('فشل في إضافة الموظف');
    }
  }

  @override
  Future<StaffModel> updateStaff(StaffModel staff) async {
    final response = await client.put(
      Uri.parse('$baseUrl/${staff.id}'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(staff.toJson()),
    );

    if (response.statusCode == 200) {
      return StaffModel.fromJson(json.decode(response.body));
    } else {
      throw ServerException('فشل في تحديث بيانات الموظف');
    }
  }

  @override
  Future<void> deleteStaff(String id) async {
    final response = await client.delete(
      Uri.parse('$baseUrl/$id'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode != 204) {
      throw ServerException('فشل في حذف الموظف');
    }
  }

  @override
  Future<StaffModel> updateStaffPerformance(String id, Map<String, dynamic> performance) async {
    final response = await client.patch(
      Uri.parse('$baseUrl/$id/performance'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(performance),
    );

    if (response.statusCode == 200) {
      return StaffModel.fromJson(json.decode(response.body));
    } else {
      throw ServerException('فشل في تحديث أداء الموظف');
    }
  }

  @override
  Future<StaffModel> updateStaffSchedule(String id, Map<String, dynamic> schedule) async {
    final response = await client.patch(
      Uri.parse('$baseUrl/$id/schedule'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(schedule),
    );

    if (response.statusCode == 200) {
      return StaffModel.fromJson(json.decode(response.body));
    } else {
      throw ServerException('فشل في تحديث جدول الموظف');
    }
  }
} 