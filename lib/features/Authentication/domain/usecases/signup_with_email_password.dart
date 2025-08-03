import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class SignUpWithEmailAndPasswordUseCase
    extends UseCase<UserEntity, SignUpParams> {
  final AuthRepository repository;

  SignUpWithEmailAndPasswordUseCase(this.repository);

  @override
  Future<Either<Failure, UserEntity>> call(SignUpParams params) async {
    return await repository.signUpWithEmailAndPassword(
      name: params.name,
      phoneNumber: params.phoneNumber,
      email: params.email,
      password: params.password,
      userType: params.userType,
    );
  }
}

class SignUpParams {
  final String name;
  final String phoneNumber;
  final String email;
  final String password;
  final String userType;

  SignUpParams({
    required this.name,
    required this.phoneNumber,
    required this.email,
    required this.password,
    required this.userType,
  });
}
