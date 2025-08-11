import '../repository/post_repository.dart';

class PickPostImageUseCase {
  final PostRepository _repo;
  PickPostImageUseCase(this._repo);
  Future<void> call() => _repo.pickImage();
  String? get path => _repo.pickedImagePath;
}
