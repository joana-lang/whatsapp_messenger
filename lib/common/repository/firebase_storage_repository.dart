import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

final FirebaseStorageRepositoryProvider = Provider(
  (ref) => FirebaseStorageRepository(),
);

class FirebaseStorageRepository {
  static const String _cloudName = 'tsvc08dv';
  static const String _uploadPreset = 'whatsapp_profile';

  Future<String> storeFileToFirebase(String ref, var file) async {
    if (file == null || (file is String && file.isEmpty)) {
      return '';
    }

    final uri = Uri.parse(
      'https://api.cloudinary.com/v1_1/$_cloudName/image/upload',
    );

    final request = http.MultipartRequest('POST', uri)
      ..fields['upload_preset'] = _uploadPreset
      ..fields['folder'] = ref;

    if (file is File) {
      request.files.add(await http.MultipartFile.fromPath('file', file.path));
    } else if (file is Uint8List) {
      request.files.add(
        http.MultipartFile.fromBytes(
          'file',
          file,
          filename: 'profile_${DateTime.now().millisecondsSinceEpoch}.jpg',
        ),
      );
    } else {
      throw Exception('Tipo de archivo no soportado para subida');
    }

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      return (data['secure_url'] as String?) ?? '';
    } else {
      throw Exception(
        'Error al subir imagen a Cloudinary (${response.statusCode}): ${response.body}',
      );
    }
  }
}
