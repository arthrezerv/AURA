import 'package:cloud_firestore/cloud_firestore.dart';

class PostModel {
  final String id;

  final String text;
  final List<String> images;

  final String ownerUid;
  final String ownerName;
  final String username;
  final String ownerPhoto;

  final int likes;
  final int comments;
  final int shares;
  final int views;

  final Timestamp createdAt;
  final Timestamp updatedAt;

  const PostModel({
    required this.id,
    required this.text,
    required this.images,
    required this.ownerUid,
    required this.ownerName,
    required this.username,
    required this.ownerPhoto,
    required this.likes,
    required this.comments,
    required this.shares,
    required this.views,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PostModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return PostModel(
      id: doc.id,
      text: data['text'] ?? '',
      images: List<String>.from(data['images'] ?? []),
      ownerUid: data['ownerUid'] ?? '',
      ownerName: data['ownerName'] ?? '',
      username: data['username'] ?? '',
      ownerPhoto: data['ownerPhoto'] ?? '',
      likes: data['likes'] ?? 0,
      comments: data['comments'] ?? 0,
      shares: data['shares'] ?? 0,
      views: data['views'] ?? 0,
      createdAt: data['createdAt'] as Timestamp,
      updatedAt: data['updatedAt'] as Timestamp,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'text': text,
      'images': images,
      'ownerUid': ownerUid,
      'ownerName': ownerName,
      'username': username,
      'ownerPhoto': ownerPhoto,
      'likes': likes,
      'comments': comments,
      'shares': shares,
      'views': views,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }

  PostModel copyWith({
    String? id,
    String? text,
    List<String>? images,
    String? ownerUid,
    String? ownerName,
    String? username,
    String? ownerPhoto,
    int? likes,
    int? comments,
    int? shares,
    int? views,
    Timestamp? createdAt,
    Timestamp? updatedAt,
  }) {
    return PostModel(
      id: id ?? this.id,
      text: text ?? this.text,
      images: images ?? this.images,
      ownerUid: ownerUid ?? this.ownerUid,
      ownerName: ownerName ?? this.ownerName,
      username: username ?? this.username,
      ownerPhoto: ownerPhoto ?? this.ownerPhoto,
      likes: likes ?? this.likes,
      comments: comments ?? this.comments,
      shares: shares ?? this.shares,
      views: views ?? this.views,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}