import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/user.dart';
import '../../domain/entities/user_type.dart';
import '../../domain/repositories/auth_repository.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository repository;

  AuthBloc({required this.repository}) : super(AuthInitial()) {
    on<LoginEvent>(_onLogin);
    on<RegisterEvent>(_onRegister);
    on<ForgotPasswordEvent>(_onForgotPassword);
    on<VerifyOtpEvent>(_onVerifyOtp);
    on<ResetPasswordEvent>(_onResetPassword);
    on<LogoutEvent>(_onLogout);
    on<CheckAuthStatusEvent>(_onCheckAuthStatus);
    on<UpdateProfileEvent>(_onUpdateProfile);
    on<ChangePasswordEvent>(_onChangePassword);
    on<TryAppEvent>(_onTryApp);
  }

  Future<void> _onLogin(LoginEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final result = await repository.login(
        email: event.email,
        password: event.password,
      );
      _handleUserResult(result, emit, (user) => AuthAuthenticated(user));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _onRegister(RegisterEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final result = await repository.register(
        email: event.email,
        name: event.fullName,
        password: event.password,
        phoneNumber: event.phone,
        userType: event.userType,
      );
      _handleUserResult(result, emit, (user) => AuthAuthenticated(user));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _onForgotPassword(ForgotPasswordEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await repository.forgotPassword(event.email);
      emit(AuthPasswordResetEmailSent());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _onVerifyOtp(VerifyOtpEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await repository.verifyOtp(
        email: event.email,
        otp: event.otp,
      );
      emit(AuthOtpVerified());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _onResetPassword(ResetPasswordEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await repository.resetPassword(
        email: event.email,
        newPassword: event.newPassword,
        otp: event.otp,
      );
      emit(AuthPasswordReset());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _onLogout(LogoutEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await repository.logout();
      emit(AuthUnauthenticated());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _onCheckAuthStatus(CheckAuthStatusEvent event, Emitter<AuthState> emit) async {
    final result = await repository.getCurrentUser();
    _handleUserResult(result, emit, (user) => AuthAuthenticated(user));
  }

  Future<void> _onUpdateProfile(UpdateProfileEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final userResult = await repository.getCurrentUser();
      final user = userResult.fold(
        (failure) => throw failure,
        (user) => user,
      );
      
      final result = await repository.updateUserProfile(
        name: event.fullName,
        phoneNumber: event.phone,
      );
      
      _handleVoidResult(result, emit, () => AuthProfileUpdated(user));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _onChangePassword(ChangePasswordEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final result = await repository.changePassword(
        currentPassword: event.currentPassword,
        newPassword: event.newPassword,
      );
      _handleVoidResult(result, emit, () => AuthPasswordChanged());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  void _onTryApp(TryAppEvent event, Emitter<AuthState> emit) {
    // Create a guest user with limited permissions
    final now = DateTime.now();
    final guestUser = User(
      id: 'guest',
      name: 'زائر',
      email: 'guest@smarteye.com',
      phoneNumber: '',
      userType: UserType.guest,
      createdAt: now,
      updatedAt: now,
    );
    emit(AuthAuthenticated(guestUser));
  }

  void _handleUserResult(
    Either<Failure, User> result,
    Emitter<AuthState> emit,
    AuthState Function(User) onSuccess,
  ) {
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (user) => emit(onSuccess(user)),
    );
  }

  void _handleVoidResult(
    Either<Failure, void> result,
    Emitter<AuthState> emit,
    AuthState Function() onSuccess,
  ) {
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (_) => emit(onSuccess()),
    );
  }
} 
