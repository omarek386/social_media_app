import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import 'pick_image.dart';
import 'upload_image.dart';
import 'update_user_profile_image.dart';

class PickAndUploadImageUseCase
    extends UseCase<String, PickAndUploadImageParams> {
  final PickImageUseCase pickImageUseCase;
  final UploadImageUseCase uploadImageUseCase;
  final UpdateUserProfileImageUseCase updateUserProfileImageUseCase;

  PickAndUploadImageUseCase({
    required this.pickImageUseCase,
    required this.uploadImageUseCase,
    required this.updateUserProfileImageUseCase,
  });

  @override
  Future<Either<Failure, String>> call(PickAndUploadImageParams params) async {
    // Step 1: Pick image
    final pickResult = await pickImageUseCase(const NoParams());

    return pickResult.fold(
      (failure) => Left(failure),
      (pickedImage) async {
        if (pickedImage == null) {
          return const Left(ImageFailure('No image selected'));
        }

        // Step 2: Upload image
        final uploadResult = await uploadImageUseCase(
          UploadImageParams(image: pickedImage),
        );

        return uploadResult.fold(
          (failure) => Left(failure),
          (imageUrl) async {
            // Step 3: Update user profile image if email is provided
            if (params.email != null) {
              final updateResult = await updateUserProfileImageUseCase(
                UpdateUserProfileImageParams(
                  email: params.email!,
                  imageUrl: imageUrl,
                ),
              );

              return updateResult.fold(
                (failure) => Left(failure),
                (_) => Right(imageUrl),
              );
            }

            // Return just the image URL if no email provided
            return Right(imageUrl);
          },
        );
      },
    );
  }
}

class PickAndUploadImageParams {
  final String? email; // Optional - if provided, will update user profile

  PickAndUploadImageParams({this.email});
}
