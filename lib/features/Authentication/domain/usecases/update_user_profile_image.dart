import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

class UpdateUserProfileImageUseCase
    extends UseCase<void, UpdateUserProfileImageParams> {
  final AuthRepository repository;

  UpdateUserProfileImageUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(
      UpdateUserProfileImageParams params) async {
    return await repository.updateUserProfileImage(
      email: params.email,
      imageUrl: params.imageUrl,
    );
  }
}

class UpdateUserProfileImageParams {
  final String email;
  final String imageUrl;

  UpdateUserProfileImageParams({
    required this.email,
    required this.imageUrl,
  });
}
