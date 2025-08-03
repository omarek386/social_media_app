import 'dart:io';
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

class PickImageUseCase extends UseCase<File?, NoParams> {
  final AuthRepository repository;

  PickImageUseCase(this.repository);

  @override
  Future<Either<Failure, File?>> call(NoParams params) async {
    return await repository.pickImage();
  }
}
