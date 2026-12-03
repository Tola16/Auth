class AuthModel {
  final String msg;
  final bool status;
  final Map? data;

  AuthModel({required this.msg, required this.status, required this.data});

  factory AuthModel.fromJson(Map json) {
    return AuthModel(
      msg: json["message"],
      status: json["status"],
      data: json["data"],
    );
  }
}
