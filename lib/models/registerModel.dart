class RegisterModel {
  final bool success ;
  final String message;

  RegisterModel({required this.success, required this.message});

  factory RegisterModel.fromJson(Map<String, dynamic> json) => RegisterModel(
    success: json['status'] ?? false,
    message: json['message'] ?? '',
  );
}
