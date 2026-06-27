/// In-app notification model.

enum NotificationType {
  reviewAlert,
  sosAlert,
  tripInvite,
  collaboratorUpdate,
  system,
}

class AppNotification {
  final String id;
  final NotificationType type;
  final String title;
  final String body;
  final String? dataJson;
  final bool isRead;
  final String createdAt;
  final String? imageUrl;

  const AppNotification({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    this.dataJson,
    this.isRead = false,
    required this.createdAt,
    this.imageUrl,
  });

  factory AppNotification.fromJson(Map<String, dynamic> json) {
    final typeStr = json['type']?.toString() ?? 'system';
    return AppNotification(
      id: json['id']?.toString() ?? '',
      type: NotificationType.values.firstWhere(
        (t) => t.name == typeStr,
        orElse: () => NotificationType.system,
      ),
      title: json['title']?.toString() ?? '',
      body: json['body']?.toString() ?? '',
      dataJson: json['data']?.toString(),
      isRead: json['is_read'] as bool? ?? false,
      createdAt: json['created_at']?.toString() ?? '',
      imageUrl: json['image_url']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type.name,
        'title': title,
        'body': body,
        'is_read': isRead,
        'created_at': createdAt,
      };

  AppNotification copyWith({bool? isRead}) => AppNotification(
        id: id,
        type: type,
        title: title,
        body: body,
        dataJson: dataJson,
        isRead: isRead ?? this.isRead,
        createdAt: createdAt,
        imageUrl: imageUrl,
      );
}
