import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../domain/entities/analysis_result_entity.dart';
import '../../../../core/error/exceptions.dart';
import 'package:dartz/dartz.dart';
import 'package:smart_eye/core/error/failures.dart';

abstract class AIAnalysisDataSource {
  Future<Either<Failure, AnalysisResultEntity>> analyzeImage(String imagePath);
  Future<Either<Failure, HygieneMetrics>> analyzeHygieneMetrics(String imagePath);
  Future<Either<Failure, ServiceQualityMetrics>> analyzeServiceQuality(String imagePath);
  Future<Map<String, dynamic>> compareProgress(
    String previousAnalysisId,
    String currentAnalysisId,
  );
  Future<List<Map<String, dynamic>>> getAnalysisHistory(String restaurantId);
  Future<void> saveAnalysisResult(Map<String, dynamic> result);
}

class AIAnalysisDataSourceImpl implements AIAnalysisDataSource {
  final http.Client client;
  final String baseUrl;

  AIAnalysisDataSourceImpl({
    required this.client,
    required this.baseUrl,
  });

  @override
  Future<Either<Failure, AnalysisResultEntity>> analyzeImage(String imagePath) async {
    try {
      final response = await client.post(
        Uri.parse('$baseUrl/analyze'),
        body: json.encode({'imagePath': imagePath}),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        return Right(AnalysisResultEntity(
          id: jsonData['id'] as String,
          restaurantId: jsonData['restaurantId'] as String,
          branchId: jsonData['branchId'] as String,
          cameraId: jsonData['cameraId'] as String,
          timestamp: DateTime.parse(jsonData['timestamp'] as String),
          status: jsonData['status'] as String,
          confidenceScore: (jsonData['confidenceScore'] as num).toDouble(),
          serviceQuality: ServiceQualityMetrics(
            serviceSpeed: (jsonData['serviceQuality']['serviceSpeed'] as num).toDouble(),
            orderAccuracy: (jsonData['serviceQuality']['orderAccuracy'] as num).toDouble(),
            staffEfficiency: (jsonData['serviceQuality']['staffEfficiency'] as num).toDouble(),
            customerSatisfaction: (jsonData['serviceQuality']['customerSatisfaction'] as num).toDouble(),
            waitingTime: (jsonData['serviceQuality']['waitingTime'] as num).toDouble(),
          ),
          hygieneMetrics: HygieneMetrics(
            kitchenCleanliness: (jsonData['hygieneMetrics']['kitchenCleanliness'] as num).toDouble(),
            diningAreaCleanliness: (jsonData['hygieneMetrics']['diningAreaCleanliness'] as num).toDouble(),
            equipmentCleanliness: (jsonData['hygieneMetrics']['equipmentCleanliness'] as num).toDouble(),
            staffHygiene: (jsonData['hygieneMetrics']['staffHygiene'] as num).toDouble(),
            violations: [],
          ),
          alerts: [],
          violations: [],
          events: [],
        ));
      } else {
        throw ServerException('فشل في تحليل الصورة: ${response.statusCode}');
      }
    } catch (e) {
      return Left(ProcessingFailure());
    }
  }

  @override
  Future<Either<Failure, HygieneMetrics>> analyzeHygieneMetrics(String imagePath) async {
    try {
      final response = await client.post(
        Uri.parse('$baseUrl/analyze-hygiene'),
        body: json.encode({'imagePath': imagePath}),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        return Right(HygieneMetrics(
          kitchenCleanliness: (jsonData['kitchenCleanliness'] as num).toDouble(),
          diningAreaCleanliness: (jsonData['diningAreaCleanliness'] as num).toDouble(),
          equipmentCleanliness: (jsonData['equipmentCleanliness'] as num).toDouble(),
          staffHygiene: (jsonData['staffHygiene'] as num).toDouble(),
          violations: [],
        ));
      } else {
        throw ServerException('فشل في تحليل النظافة: ${response.statusCode}');
      }
    } catch (e) {
      return Left(ProcessingFailure());
    }
  }

  @override
  Future<Either<Failure, ServiceQualityMetrics>> analyzeServiceQuality(String imagePath) async {
    try {
      final response = await client.post(
        Uri.parse('$baseUrl/analyze-service-quality'),
        body: json.encode({'imagePath': imagePath}),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        return Right(ServiceQualityMetrics(
          serviceSpeed: (jsonData['serviceSpeed'] as num).toDouble(),
          orderAccuracy: (jsonData['orderAccuracy'] as num).toDouble(),
          staffEfficiency: (jsonData['staffEfficiency'] as num).toDouble(),
          customerSatisfaction: (jsonData['customerSatisfaction'] as num).toDouble(),
          waitingTime: (jsonData['waitingTime'] as num).toDouble(),
        ));
      } else {
        throw ServerException('فشل في تحليل جودة الخدمة: ${response.statusCode}');
      }
    } catch (e) {
      return Left(ProcessingFailure());
    }
  }

  @override
  Future<Map<String, dynamic>> compareProgress(
    String previousAnalysisId,
    String currentAnalysisId,
  ) async {
    try {
      final response = await client.post(
        Uri.parse('$baseUrl/compare'),
        body: json.encode({
          'previousAnalysisId': previousAnalysisId,
          'currentAnalysisId': currentAnalysisId,
        }),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        return json.decode(response.body) as Map<String, dynamic>;
      } else {
        throw ServerException('فشل في مقارنة التقدم: ${response.statusCode}');
      }
    } catch (e) {
      throw ServerException('حدث خطأ أثناء مقارنة التقدم: ${e.toString()}');
    }
  }

  @override
  Future<List<Map<String, dynamic>>> getAnalysisHistory(
    String restaurantId,
  ) async {
    try {
      final response = await client.get(
        Uri.parse('$baseUrl/history/$restaurantId'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList.cast<Map<String, dynamic>>();
      } else {
        throw ServerException('فشل في جلب سجل التحليل: ${response.statusCode}');
      }
    } catch (e) {
      throw ServerException('حدث خطأ أثناء جلب سجل التحليل: ${e.toString()}');
    }
  }

  @override
  Future<void> saveAnalysisResult(Map<String, dynamic> result) async {
    try {
      final response = await client.post(
        Uri.parse('$baseUrl/save'),
        body: json.encode(result),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode != 200) {
        throw ServerException('فشل في حفظ نتيجة التحليل: ${response.statusCode}');
      }
    } catch (e) {
      throw ServerException('حدث خطأ أثناء حفظ نتيجة التحليل: ${e.toString()}');
    }
  }
} 
