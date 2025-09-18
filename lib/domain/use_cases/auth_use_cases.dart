import 'package:injectable/injectable.dart';
import 'package:stylish_task/domain/entities/user_entity.dart';
import 'package:stylish_task/domain/repositories/auth_repository.dart';

@injectable
class AuthUseCases {
  final AuthRepository _authRepository;

  AuthUseCases(this._authRepository);

  Future<UserEntity> signIn({
    required String email,
    required String password,
  }) async {
    return await _authRepository.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<UserEntity> signUp({
    required String email,
    required String password,
  }) async {
    return await _authRepository.signUpWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<void> signOut() async {
    await _authRepository.signOut();
  }

  Future<void> setupAccount({
    required String userId,
    required String additionalText,
  }) async {
    await _authRepository.updateUserAdditionalText(
      userId: userId,
      additionalText: additionalText,
    );
  }

  Future<UserEntity?> getUserData(String userId) async {
    return await _authRepository.getUserData(userId);
  }

  UserEntity? get currentUser => _authRepository.currentUser;

  Future<bool> isEmailAlreadyInUse(String email) async {
    return await _authRepository.isEmailAlreadyInUse(email);
  }
}
