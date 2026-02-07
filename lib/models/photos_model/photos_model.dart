import 'dart:convert';
import 'package:flutter/foundation.dart';

@immutable
class PhotosModel {
  final int? userId;
  final int? id;
  final String? title;
  final String? body;

  const PhotosModel({this.userId, this.id, this.title, this.body});

  @override
  String toString() {
    return 'PhotosModel(userId: $userId, id: $id, title: $title, body: $body)';
  }

  factory PhotosModel.fromMap(Map<String, dynamic> data) => PhotosModel(
    userId: data['userId'] as int?,
    id: data['id'] as int?,
    title: data['title'] as String?,
    body: data['body'] as String?,
  );

  Map<String, dynamic> toMap() => {
    'userId': userId,
    'id': id,
    'title': title,
    'body': body,
  };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [PhotosModel].
  factory PhotosModel.fromJson(String data) {
    return PhotosModel.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [PhotosModel] to a JSON string.
  String toJson() => json.encode(toMap());

  PhotosModel copyWith({int? userId, int? id, String? title, String? body}) {
    return PhotosModel(
      userId: userId ?? this.userId,
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
    );
  }
}
