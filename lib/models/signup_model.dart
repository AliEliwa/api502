class SignUpModel {
  SignUpModel({
    required this.status,
    required this.message,
    required this.data,
  });

  final String? status;
  final String? message;
  final Data? data;

  SignUpModel copyWith({
    String? status,
    String? message,
    Data? data,
  }) {
    return SignUpModel(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  factory SignUpModel.fromJson(Map<String, dynamic> json){
    return SignUpModel(
      status: json["status"],
      message: json["message"],
      data: json["data"] == null ? null : Data.fromJson(json["data"]),
    );
  }

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data?.toJson(),
  };

  @override
  String toString(){
    return "$status, $message, $data, ";
  }
}

class Data {
  Data({
    required this.user,
    required this.otp,
  });

  final User? user;
  final int? otp;

  Data copyWith({
    User? user,
    int? otp,
  }) {
    return Data(
      user: user ?? this.user,
      otp: otp ?? this.otp,
    );
  }

  factory Data.fromJson(Map<String, dynamic> json){
    return Data(
      user: json["user"] == null ? null : User.fromJson(json["user"]),
      otp: json["otp"],
    );
  }

  Map<String, dynamic> toJson() => {
    "user": user?.toJson(),
    "otp": otp,
  };

  @override
  String toString(){
    return "$user, $otp, ";
  }
}

class User {
  User({
    required this.name,
    required this.phone,
    required this.updatedAt,
    required this.createdAt,
    required this.id,
  });

  final String? name;
  final String? phone;
  final DateTime? updatedAt;
  final DateTime? createdAt;
  final int? id;

  User copyWith({
    String? name,
    String? phone,
    DateTime? updatedAt,
    DateTime? createdAt,
    int? id,
  }) {
    return User(
      name: name ?? this.name,
      phone: phone ?? this.phone,
      updatedAt: updatedAt ?? this.updatedAt,
      createdAt: createdAt ?? this.createdAt,
      id: id ?? this.id,
    );
  }

  factory User.fromJson(Map<String, dynamic> json){
    return User(
      name: json["name"],
      phone: json["phone"],
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      id: json["id"],
    );
  }

  Map<String, dynamic> toJson() => {
    "name": name,
    "phone": phone,
    "updated_at": updatedAt?.toIso8601String(),
    "created_at": createdAt?.toIso8601String(),
    "id": id,
  };

  @override
  String toString(){
    return "$name, $phone, $updatedAt, $createdAt, $id, ";
  }
}
