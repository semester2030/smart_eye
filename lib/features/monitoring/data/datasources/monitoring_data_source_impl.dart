import 'package:http/http.dart' as http;
import 'monitoring_data_source.dart';

class MonitoringDataSourceImpl implements MonitoringDataSource {
  final http.Client client;
  final String baseUrl;

  MonitoringDataSourceImpl({
    required this.client,
    required this.baseUrl,
  });

  @override
  Future<void> startLiveMonitoring() async {
    final response = await client.post(
      Uri.parse('$baseUrl/live/start'),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to start live monitoring');
    }
  }

  @override
  Future<void> pauseStreaming() async {
    final response = await client.post(
      Uri.parse('$baseUrl/live/pause'),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to pause streaming');
    }
  }

  @override
  Future<void> resumeStreaming() async {
    final response = await client.post(
      Uri.parse('$baseUrl/live/resume'),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to resume streaming');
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

  @override
  Future<void> startMovementTracking() async {
    final response = await client.post(
      Uri.parse('$baseUrl/movement/start'),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to start movement tracking');
    }
  }

  @override
  Future<void> pauseMovementTracking() async {
    final response = await client.post(
      Uri.parse('$baseUrl/movement/pause'),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to pause movement tracking');
    }
  }

  @override
  Future<void> resumeMovementTracking() async {
    final response = await client.post(
      Uri.parse('$baseUrl/movement/resume'),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to resume movement tracking');
    }
  }

  @override
  Future<void> startQueueAnalysis() async {
    final response = await client.post(
      Uri.parse('$baseUrl/queue/start'),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to start queue analysis');
    }
  }

  @override
  Future<void> pauseQueueAnalysis() async {
    final response = await client.post(
      Uri.parse('$baseUrl/queue/pause'),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to pause queue analysis');
    }
  }

  @override
  Future<void> resumeQueueAnalysis() async {
    final response = await client.post(
      Uri.parse('$baseUrl/queue/resume'),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to resume queue analysis');
    }
  }
} 