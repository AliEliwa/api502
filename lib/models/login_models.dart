class LogInModel {
  LogInModel({
    required this.message,
    required this.data,
  });

  final String? message;
  final Data? data;

  LogInModel copyWith({
    String? message,
    Data? data,
  }) {
    return LogInModel(
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  factory LogInModel.fromJson(Map<String, dynamic> json){
    return LogInModel(
      message: json["message"],
      data: json["data"] == null ? null : Data.fromJson(json["data"]),
    );
  }

  Map<String, dynamic> toJson() => {
    "message": message,
    "data": data?.toJson(),
  };

  @override
  String toString(){
    return "$message, $data, ";
  }
}

class Data {
  Data({
    required this.token,
    required this.isAdmin,
    required this.userId,
    required this.userName,
    required this.email,
  });

  final String? token;
  final bool? isAdmin;
  final String? userId;
  final String? userName;
  final String? email;

  Data copyWith({
    String? token,
    bool? isAdmin,
    String? userId,
    String? userName,
    String? email,
  }) {
    return Data(
      token: token ?? this.token,
      isAdmin: isAdmin ?? this.isAdmin,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      email: email ?? this.email,
    );
  }

  factory Data.fromJson(Map<String, dynamic> json){
    return Data(
      token: json["token"],
      isAdmin: json["isAdmin"],
      userId: json["userId"],
      userName: json["userName"],
      email: json["email"],
    );
  }

  Map<String, dynamic> toJson() => {
    "token": token,
    "isAdmin": isAdmin,
    "userId": userId,
    "userName": userName,
    "email": email,
  };

  @override
  String toString(){
    return "$token, $isAdmin, $userId, $userName, $email, ";
  }
}
