class PasswordModel {
  final int? id;
  final String platform;
  final String encryptedPassword;
  final String iv;
  final DateTime? updatedAt;
  final bool favorite;
  final DateTime createdAt;
  final int encrypted;

  PasswordModel({
    this.id,
    required this.platform,
    required this.encryptedPassword,
    required this.iv,
    this.updatedAt,
    this.favorite = false,
    required this.createdAt,
    required this.encrypted
  });

  factory PasswordModel.fromJson(Map<String, dynamic> m) {
    return PasswordModel(
      id: m["id"] as int?,
      platform: m["platform"] as String,
      encryptedPassword: m["encrypt"] as String,
      iv: m["iv"] as String,
      encrypted: m["encrypted"],
      favorite: (m["favorite"] ?? 0) == 1,
      updatedAt: m["updated"] != null
          ? DateTime.fromMillisecondsSinceEpoch(m["updated"])
          : null,
      createdAt: DateTime.fromMillisecondsSinceEpoch(m["time"]),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "platform": platform,
      "encrypt": encryptedPassword,
      "iv": iv,
      "favorite": favorite ? 1 : 0,
      "updated": updatedAt?.millisecondsSinceEpoch,
      "time": createdAt.millisecondsSinceEpoch,
      "encrypted":encrypted
    };
  }
}
