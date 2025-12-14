class ApiEndpoints {
  ApiEndpoints._();

  static const String api = '/api';

  static const String uploadUrl = '$api/upload-url';
  static const String trash = '$api/trash';
  static const String health = '/health';

  static String trashDetail(String id) => '$api/trash/$id';
}
