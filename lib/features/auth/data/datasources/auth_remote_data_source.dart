import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/user.dart' as domain;
import '../../domain/entities/user_type.dart';
import '../../../../core/error/failures.dart';

abstract class AuthRemoteDataSource {
  Future<domain.User> login(String email, String password);
  Future<domain.User> register(String email, String password, String name, String phoneNumber, UserType userType);
  Future<void> forgotPassword(String email);
  Future<void> verifyOtp(String email, String otp);
  Future<void> resetPassword(String email, String newPassword, String otp);
  Future<void> logout();
  Future<domain.User?> getCurrentUser();
  Future<void> updateProfile({
    required String name,
    required String phoneNumber,
    Map<String, dynamic>? metadata,
  });
  Future<void> changePassword({required String currentPassword, required String newPassword});
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  AuthRemoteDataSourceImpl({
    FirebaseAuth? auth,
    FirebaseFirestore? firestore,
  })  : _auth = auth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  @override
  Future<domain.User> login(String email, String password) async {
    try {
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return _getUserFromFirebaseUser(userCredential);
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<domain.User> register(String email, String password, String name, String phoneNumber, UserType userType) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      final user = userCredential.user!;
      await _firestore.collection('users').doc(user.uid).set({
        'name': name,
        'email': email,
        'phoneNumber': phoneNumber,
        'userType': userType.value,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      return domain.User(
        id: user.uid,
        name: name,
        email: email,
        phoneNumber: phoneNumber,
        userType: userType,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<void> forgotPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<void> verifyOtp(String email, String otp) async {
    try {
      // Implement OTP verification logic here
      // This is a placeholder implementation
      await Future.delayed(const Duration(seconds: 1));
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<void> resetPassword(String email, String newPassword, String otp) async {
    try {
      // Implement password reset logic here
      // This is a placeholder implementation
      await Future.delayed(const Duration(seconds: 1));
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<void> logout() async {
    try {
      await _auth.signOut();
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<domain.User?> getCurrentUser() async {
    try {
      final user = _auth.currentUser;
      if (user != null) {
        final userDoc = await _firestore.collection('users').doc(user.uid).get();
        return domain.User(
          id: user.uid,
          name: userDoc.get('name') ?? '',
          email: user.email ?? '',
          phoneNumber: userDoc.get('phoneNumber') ?? '',
          userType: UserTypeExtension.fromString(userDoc.get('userType') ?? ''),
          createdAt: (userDoc.get('createdAt') as Timestamp).toDate(),
          updatedAt: (userDoc.get('updatedAt') as Timestamp).toDate(),
        );
      }
      return null;
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<void> updateProfile({
    required String name,
    required String phoneNumber,
    Map<String, dynamic>? metadata,
  }) async {
    try {
      final user = _auth.currentUser;
      if (user != null) {
        await _firestore.collection('users').doc(user.uid).update({
          'name': name,
          'phoneNumber': phoneNumber,
          'updatedAt': FieldValue.serverTimestamp(),
          if (metadata != null) ...metadata,
        });
      }
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      final user = _auth.currentUser;
      if (user != null) {
        // Re-authenticate user
        final credential = EmailAuthProvider.credential(
          email: user.email!,
          password: currentPassword,
        );
        await user.reauthenticateWithCredential(credential);
        
        // Change password
        await user.updatePassword(newPassword);
      }
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  domain.User _getUserFromFirebaseUser(UserCredential userCredential) {
    return domain.User(
      id: userCredential.user!.uid,
      name: userCredential.user!.displayName ?? '',
      email: userCredential.user!.email ?? '',
      phoneNumber: userCredential.user!.phoneNumber ?? '',
      userType: UserType.guest,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }
} 
