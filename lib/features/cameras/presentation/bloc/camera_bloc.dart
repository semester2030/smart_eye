import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_cameras_usecase.dart';
import '../../domain/usecases/add_camera_usecase.dart';
import '../../domain/usecases/discover_cameras_usecase.dart';
import '../../domain/usecases/test_camera_connection_usecase.dart';
import '../../domain/usecases/delete_camera_usecase.dart';
import '../../domain/repositories/camera_repository.dart';
import 'camera_event.dart';
import 'camera_state.dart';

/// Camera BLoC
/// منطق إدارة الكاميرات
class CameraBloc extends Bloc<CameraEvent, CameraState> {
  final GetCamerasUseCase getCamerasUseCase;
  final AddCameraUseCase addCameraUseCase;
  final DiscoverCamerasUseCase discoverCamerasUseCase;
  final TestCameraConnectionUseCase testCameraConnectionUseCase;
  final DeleteCameraUseCase deleteCameraUseCase;
  final CameraRepository repository;

  CameraBloc({
    required this.getCamerasUseCase,
    required this.addCameraUseCase,
    required this.discoverCamerasUseCase,
    required this.testCameraConnectionUseCase,
    required this.deleteCameraUseCase,
    required this.repository,
  }) : super(const CameraInitial()) {
    on<LoadCamerasEvent>(_onLoadCameras);
    on<DiscoverCamerasEvent>(_onDiscoverCameras);
    on<AddCameraEvent>(_onAddCamera);
    on<UpdateCameraEvent>(_onUpdateCamera);
    on<DeleteCameraEvent>(_onDeleteCamera);
    on<TestCameraConnectionEvent>(_onTestConnection);
    on<RefreshCamerasEvent>(_onRefreshCameras);
  }

  /// Load cameras handler
  /// معالج تحميل الكاميرات
  Future<void> _onLoadCameras(
    LoadCamerasEvent event,
    Emitter<CameraState> emit,
  ) async {
    emit(const CameraLoading());

    final result = await getCamerasUseCase(event.branchId);

    result.fold(
      (failure) => emit(CameraError(failure.message)),
      (cameras) => emit(CamerasLoaded(cameras)),
    );
  }

  /// Discover cameras handler
  /// معالج اكتشاف الكاميرات
  Future<void> _onDiscoverCameras(
    DiscoverCamerasEvent event,
    Emitter<CameraState> emit,
  ) async {
    emit(const CameraOperationInProgress('جاري البحث عن الكاميرات...'));

    final result = await discoverCamerasUseCase();

    result.fold(
      (failure) => emit(CameraError(failure.message)),
      (cameras) => emit(CamerasDiscovered(cameras)),
    );
  }

  /// Add camera handler
  /// معالج إضافة كاميرا
  Future<void> _onAddCamera(
    AddCameraEvent event,
    Emitter<CameraState> emit,
  ) async {
    emit(const CameraOperationInProgress('جاري إضافة الكاميرا...'));

    final result = await addCameraUseCase(event.params);

    result.fold(
      (failure) => emit(CameraError(failure.message)),
      (camera) => emit(CameraAdded(camera)),
    );
  }

  /// Update camera handler
  /// معالج تحديث كاميرا
  Future<void> _onUpdateCamera(
    UpdateCameraEvent event,
    Emitter<CameraState> emit,
  ) async {
    emit(const CameraOperationInProgress('جاري تحديث الكاميرا...'));

    final result = await repository.updateCamera(event.camera);

    result.fold(
      (failure) => emit(CameraError(failure.message)),
      (camera) => emit(CameraUpdated(camera)),
    );
  }

  /// Delete camera handler
  /// معالج حذف كاميرا
  Future<void> _onDeleteCamera(
    DeleteCameraEvent event,
    Emitter<CameraState> emit,
  ) async {
    emit(const CameraOperationInProgress('جاري حذف الكاميرا...'));

    final result = await deleteCameraUseCase(event.cameraId);

    result.fold(
      (failure) => emit(CameraError(failure.message)),
      (_) => emit(CameraDeleted(event.cameraId)),
    );
  }

  /// Test camera connection handler
  /// معالج اختبار اتصال الكاميرا
  Future<void> _onTestConnection(
    TestCameraConnectionEvent event,
    Emitter<CameraState> emit,
  ) async {
    emit(const CameraOperationInProgress('جاري اختبار الاتصال...'));

    final result = await testCameraConnectionUseCase(event.params);

    result.fold(
      (failure) => emit(CameraError(failure.message)),
      (isConnected) => emit(CameraConnectionTested(
        isConnected: isConnected,
        message: isConnected
            ? 'تم الاتصال بنجاح!'
            : 'فشل الاتصال بالكاميرا',
      )),
    );
  }

  /// Refresh cameras handler
  /// معالج تحديث الكاميرات
  Future<void> _onRefreshCameras(
    RefreshCamerasEvent event,
    Emitter<CameraState> emit,
  ) async {
    final result = await getCamerasUseCase(event.branchId);

    result.fold(
      (failure) => emit(CameraError(failure.message)),
      (cameras) => emit(CamerasLoaded(cameras)),
    );
  }
}

