import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import 'package:path_provider/path_provider.dart';

@injectable
class DownloadService {
  DownloadService(this._dio);

  final Dio _dio;
  static const String cachedPdfName = 'cached_pdf.pdf';

  Future<String> downloadAndCachePDF(String pdfUrl) async {
    try {
      final response = await _dio.get<dynamic>(
        pdfUrl,
        options: Options(
          responseType: ResponseType.bytes,
          followRedirects: true,
          validateStatus: (status) {
            return status != null && status < 500;
          },
        ),
      );
      final bytes = Uint8List.fromList(response.data as List<int>);

      final tempDir = await getTemporaryDirectory();
      final filePath = '${tempDir.path}/$cachedPdfName';
      final file = File(filePath);
      await file.writeAsBytes(bytes);
      return filePath;
    } catch (e) {
      throw Exception('Failed to download and cache PDF: $e');
    }
  }
}
