import 'dart:io';
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

class UploadImageUseCase extends UseCase<String, UploadImageParams> {
  final AuthRepository repository;

  UploadImageUseCase(this.repository);

  @override
  Future<Either<Failure, String>> call(UploadImageParams params) async {
    return await repository.uploadImage(params.image);
  }
}

class UploadImageParams {
  final File image;

  UploadImageParams({required this.image});
}
