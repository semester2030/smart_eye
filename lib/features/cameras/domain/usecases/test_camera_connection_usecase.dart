import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../repositories/camera_repository.dart';

/// Test camera connection use case
/// حالة استخدام اختبار اتصال الكاميرا
class TestCameraConnectionUseCase {
  final CameraRepository repository;

  TestCameraConnectionUseCase(this.repository);

  Future<Either<Failure, bool>> call(TestConnectionParams params) async {
    return await repository.testConnection(params.ipAddress, params.port);
  }
}

class TestConnectionParams extends Equatable {
  final String ipAddress;
  final int port;

  const TestConnectionParams({
    required this.ipAddress,
    this.port = 554,
  });

  @override
  List<Object?> get props => [ipAddress, port];
}

