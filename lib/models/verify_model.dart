class VerifiedModel {
  VerifiedModel({
    required this.status,
    required this.message,
    required this.data,
  });

  final String? status;
  final String? message;
  final Data? data;

  VerifiedModel copyWith({
    String? status,
    String? message,
    Data? data,
  }) {
    return VerifiedModel(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  factory VerifiedModel.fromJson(Map<String, dynamic> json){
    return VerifiedModel(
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
    required this.accessToken,
  });

  final User? user;
  final String? accessToken;

  Data copyWith({
    User? user,
    String? accessToken,
  }) {
    return Data(
      user: user ?? this.user,
      accessToken: accessToken ?? this.accessToken,
    );
  }

  factory Data.fromJson(Map<String, dynamic> json){
    return Data(
      user: json["user"] == null ? null : User.fromJson(json["user"]),
      accessToken: json["access_token"],
    );
  }

  Map<String, dynamic> toJson() => {
    "user": user?.toJson(),
    "access_token": accessToken,
  };

  @override
  String toString(){
    return "$user, $accessToken, ";
  }
}

class User {
  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.emailVerifiedAt,
    required this.phoneVerifiedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.providerId,
  });

  final int? id;
  final String? name;
  final dynamic email;
  final String? phone;
  final dynamic emailVerifiedAt;
  final DateTime? phoneVerifiedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final dynamic providerId;

  User copyWith({
    int? id,
    String? name,
    dynamic? email,
    String? phone,
    dynamic? emailVerifiedAt,
    DateTime? phoneVerifiedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    dynamic? providerId,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      emailVerifiedAt: emailVerifiedAt ?? this.emailVerifiedAt,
      phoneVerifiedAt: phoneVerifiedAt ?? this.phoneVerifiedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      providerId: providerId ?? this.providerId,
    );
  }

  factory User.fromJson(Map<String, dynamic> json){
    return User(
      id: json["id"],
      name: json["name"],
      email: json["email"],
      phone: json["phone"],
      emailVerifiedAt: json["email_verified_at"],
      phoneVerifiedAt: DateTime.tryParse(json["phone_verified_at"] ?? ""),
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      providerId: json["provider_id"],
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "email": email,
    "phone": phone,
    "email_verified_at": emailVerifiedAt,
    "phone_verified_at": phoneVerifiedAt?.toIso8601String(),
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "provider_id": providerId,
  };

  @override
  String toString(){
    return "$id, $name, $email, $phone, $emailVerifiedAt, $phoneVerifiedAt, $createdAt, $updatedAt, $providerId, ";
  }
}
