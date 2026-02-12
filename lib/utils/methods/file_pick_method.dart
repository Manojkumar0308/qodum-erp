import 'package:file_picker/file_picker.dart';

class FilePickerHelper {
  /// Pick single document file
  static Future<PlatformFile?> pickDocument() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowMultiple: false,
        allowedExtensions: ['pdf', 'doc', 'docx', 'xls', 'xlsx', 'ppt', 'pptx'],
      );

      if (result != null && result.files.isNotEmpty) {
        return result.files.first;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Pick multiple document files (optional use)
  static Future<List<PlatformFile>> pickMultipleDocuments() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowMultiple: true,
        allowedExtensions: ['pdf', 'doc', 'docx', 'xls', 'xlsx', 'ppt', 'pptx'],
      );

      return result?.files ?? [];
    } catch (e) {
      return [];
    }
  }
}
