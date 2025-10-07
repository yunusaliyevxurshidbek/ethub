class DeviceSessionModel {
  final int id;
  final String deviceId;
  final String deviceType;
  final String name;
  final String os;
  final String appVersion;
  final String lastIp;
  final String lastUserAgent;
  final DateTime firstSeen;
  final DateTime lastSeen;
  final bool isRemoved;
  final DateTime? removedAt;

  const DeviceSessionModel({
    required this.id,
    required this.deviceId,
    required this.deviceType,
    required this.name,
    required this.os,
    required this.appVersion,
    required this.lastIp,
    required this.lastUserAgent,
    required this.firstSeen,
    required this.lastSeen,
    required this.isRemoved,
    required this.removedAt,
  });

  factory DeviceSessionModel.fromJson(Map<String, dynamic> json) {
    return DeviceSessionModel(
      id: json["id"],
      deviceId: json["device_id"],
      deviceType: json["device_type"],
      name: json["name"],
      os: json["os"],
      appVersion: json["app_version"],
      lastIp: json["last_ip"],
      lastUserAgent: json["last_user_agent"],
      firstSeen: DateTime.parse(json["first_seen_datetime"]),
      lastSeen: DateTime.parse(json["last_seen_datetime"]),
      isRemoved: json["is_removed"],
      removedAt: json["removed_datetime"] != null
          ? DateTime.parse(json["removed_datetime"])
          : null,
    );
  }

  List<Object?> get props => [
    id,
    deviceId,
    deviceType,
    name,
    os,
    appVersion,
    lastIp,
    lastUserAgent,
    firstSeen,
    lastSeen,
    isRemoved,
    removedAt,
  ];
}
