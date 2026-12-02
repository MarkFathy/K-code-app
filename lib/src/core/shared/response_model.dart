class ResponseModel<T> {
  final bool success;
  final String? message;
  final T? data;

  ResponseModel({
    required this.success,
    required this.message,
    this.data,
  });

  factory ResponseModel.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic json)? fromJsonT,
  ) {
    final rawStatus = json["status"] ?? json["success"];
    final bool isSuccess;
    if (rawStatus is bool) {
      isSuccess = rawStatus;
    } else if (rawStatus is int) {
      isSuccess = rawStatus == 1;
    } else if (rawStatus is String) {
      isSuccess = rawStatus.toLowerCase() == 'true' ||
          rawStatus == '1' ||
          rawStatus.toLowerCase() == 'success';
    } else {
      isSuccess = true;
    }

    return ResponseModel<T>(
      success: isSuccess,
      message: (json["message"] ?? '').toString(),
      data: (json["data"] != null && fromJsonT != null)
          ? fromJsonT(json["data"])
          : null,
    );
  }
}
