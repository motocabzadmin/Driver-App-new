import 'dart:io';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

Future<File> uint8ListToFile(Uint8List data, String fileName) async {
  // Get the temporary directory for the app
  final directory = await getTemporaryDirectory();

  // Create a file path for the file in the temporary directory
  final filePath = '${directory.path}/$fileName';

  // Create the file and write the data as bytes
  final file = File(filePath);
  await file.writeAsBytes(data);

  return file;
}