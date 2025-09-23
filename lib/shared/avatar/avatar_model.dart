import 'package:flutter/material.dart';

/// Model representing a user with avatar information
class AvatarModel {
  final String id;
  final String name;
  final String? imageUrl;
  final Color? backgroundColor;

  const AvatarModel({
    required this.id,
    required this.name,
    this.imageUrl,
    this.backgroundColor,
  });

  /// Create a copy of this user with updated fields
  AvatarModel copyWith({
    String? id,
    String? name,
    String? imageUrl,
    Color? backgroundColor,
  }) {
    return AvatarModel(
      id: id ?? this.id,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      backgroundColor: backgroundColor ?? this.backgroundColor,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AvatarModel &&
        other.id == id &&
        other.name == name &&
        other.imageUrl == imageUrl &&
        other.backgroundColor == backgroundColor;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        imageUrl.hashCode ^
        backgroundColor.hashCode;
  }

  @override
  String toString() {
    return 'AvatarModel(id: $id, name: $name, imageUrl: $imageUrl, backgroundColor: $backgroundColor)';
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'backgroundColor': backgroundColor?.toARGB32().toRadixString(16),
      // Convert Color to hex string
    };
  }
}
