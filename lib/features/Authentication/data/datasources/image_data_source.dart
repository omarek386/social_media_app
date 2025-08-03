import 'dart:io';
import 'package:image_picker/image_picker.dart';

abstract class ImageDataSource {
  Future<File?> pickImage();
}

class ImageDataSourceImpl implements ImageDataSource {
  final ImagePicker imagePicker;

  ImageDataSourceImpl({required this.imagePicker});

  @override
  Future<File?> pickImage() async {
    final XFile? image =
        await imagePicker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      return File(image.path);
    }
    return null;
  }
}
