import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:path/path.dart';

abstract class StorageDataSource {
  Future<String> uploadImage(File image);
}

class StorageDataSourceImpl implements StorageDataSource {
  final SupabaseClient supabaseClient;

  StorageDataSourceImpl({required this.supabaseClient});

  @override
  Future<String> uploadImage(File image) async {
    final String path = basename(image.path);

    await supabaseClient.storage.from('Easy_learn').upload(path, image);

    return supabaseClient.storage.from('Easy_learn').getPublicUrl(path);
  }
}
