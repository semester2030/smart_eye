import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/error/exceptions.dart';
import '../models/restaurant_model.dart';

abstract class RestaurantRemoteDataSource {
  /// جلب قائمة المطاعم من API
  Future<List<RestaurantModel>> getRestaurants();
  
  /// جلب مطعم محدد من API
  Future<RestaurantModel> getRestaurant(String id);
  
  /// إنشاء مطعم جديد
  Future<RestaurantModel> createRestaurant(RestaurantModel restaurant);
  
  /// تحديث بيانات مطعم
  Future<RestaurantModel> updateRestaurant(RestaurantModel restaurant);
  
  /// حذف مطعم
  Future<bool> deleteRestaurant(String id);
  
  /// جلب المطاعم حسب المالك
  Future<List<RestaurantModel>> getRestaurantsByOwner(String ownerId);
  
  /// تحديث حالة المطعم
  Future<RestaurantModel> toggleRestaurantStatus(String id, bool isActive);
  
  /// تحديث حالة المراقبة
  Future<RestaurantModel> updateMonitoringStatus(String id, bool isMonitored, int activeCamerasCount);
  
  /// تحديث تقييم المطعم
  Future<RestaurantModel> updateRating(String id, double rating, int reviewCount);
}

class RestaurantRemoteDataSourceImpl implements RestaurantRemoteDataSource {
  final http.Client client;
  final String baseUrl;

  RestaurantRemoteDataSourceImpl({
    required this.client,
    required this.baseUrl,
  });

  @override
  Future<List<RestaurantModel>> getRestaurants() async {
    try {
      final response = await client.get(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList
            .map((json) => RestaurantModel.fromJson(json))
            .toList();
      } else {
        throw ServerException('فشل في جلب قائمة المطاعم');
      }
    } catch (e) {
      throw ServerException('حدث خطأ في الاتصال بالخادم');
    }
  }

  @override
  Future<RestaurantModel> getRestaurant(String id) async {
    try {
      final response = await client.get(
        Uri.parse('$baseUrl/$id'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        return RestaurantModel.fromJson(json.decode(response.body));
      } else {
        throw ServerException('فشل في جلب بيانات المطعم');
      }
    } catch (e) {
      throw ServerException('حدث خطأ في الاتصال بالخادم');
    }
  }

  @override
  Future<RestaurantModel> createRestaurant(RestaurantModel restaurant) async {
    try {
      final response = await client.post(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(restaurant.toJson()),
      );

      if (response.statusCode == 201) {
        return RestaurantModel.fromJson(json.decode(response.body));
      } else {
        throw ServerException('فشل في إنشاء المطعم');
      }
    } catch (e) {
      throw ServerException('حدث خطأ في الاتصال بالخادم');
    }
  }

  @override
  Future<RestaurantModel> updateRestaurant(RestaurantModel restaurant) async {
    try {
      final response = await client.put(
        Uri.parse('$baseUrl/${restaurant.id}'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(restaurant.toJson()),
      );

      if (response.statusCode == 200) {
        return RestaurantModel.fromJson(json.decode(response.body));
      } else {
        throw ServerException('فشل في تحديث بيانات المطعم');
      }
    } catch (e) {
      throw ServerException('حدث خطأ في الاتصال بالخادم');
    }
  }

  @override
  Future<bool> deleteRestaurant(String id) async {
    try {
      final response = await client.delete(
        Uri.parse('$baseUrl/$id'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        return true;
      } else {
        throw ServerException('فشل في حذف المطعم');
      }
    } catch (e) {
      throw ServerException('حدث خطأ في الاتصال بالخادم');
    }
  }

  @override
  Future<List<RestaurantModel>> getRestaurantsByOwner(String ownerId) async {
    try {
      final response = await client.get(
        Uri.parse('$baseUrl/owner/$ownerId'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((json) => RestaurantModel.fromJson(json)).toList();
      } else {
        throw ServerException('فشل في جلب مطاعم المالك');
      }
    } catch (e) {
      throw ServerException('حدث خطأ في الاتصال بالخادم');
    }
  }

  @override
  Future<RestaurantModel> toggleRestaurantStatus(String id, bool isActive) async {
    try {
      final response = await client.patch(
        Uri.parse('$baseUrl/$id/status'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'isActive': isActive}),
      );

      if (response.statusCode == 200) {
        return RestaurantModel.fromJson(json.decode(response.body));
      } else {
        throw ServerException('فشل في تحديث حالة المطعم');
      }
    } catch (e) {
      throw ServerException('حدث خطأ في الاتصال بالخادم');
    }
  }

  @override
  Future<RestaurantModel> updateMonitoringStatus(
    String id,
    bool isMonitored,
    int activeCamerasCount,
  ) async {
    try {
      final response = await client.patch(
        Uri.parse('$baseUrl/$id/monitoring'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'isMonitored': isMonitored,
          'activeCamerasCount': activeCamerasCount,
        }),
      );

      if (response.statusCode == 200) {
        return RestaurantModel.fromJson(json.decode(response.body));
      } else {
        throw ServerException('فشل في تحديث حالة المراقبة');
      }
    } catch (e) {
      throw ServerException('حدث خطأ في الاتصال بالخادم');
    }
  }

  @override
  Future<RestaurantModel> updateRating(String id, double rating, int reviewCount) async {
    try {
      final response = await client.patch(
        Uri.parse('$baseUrl/$id/rating'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'rating': rating,
          'reviewCount': reviewCount,
        }),
      );

      if (response.statusCode == 200) {
        return RestaurantModel.fromJson(json.decode(response.body));
      } else {
        throw ServerException('فشل في تحديث تقييم المطعم');
      }
    } catch (e) {
      throw ServerException('حدث خطأ في الاتصال بالخادم');
    }
  }
} 
