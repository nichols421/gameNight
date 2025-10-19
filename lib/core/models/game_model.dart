import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

class GameModel extends Equatable {
  final String id;
  final String title;
  final String? description;
  final String? imageUrl;
  final String ownerId; // User ID of the game owner
  final List<String> rulebookImageUrls; // URLs to rulebook photos
  final String? rulebookSummary; // AI-generated summary of the rules
  final String? rulebookAudioUrl; // URL to audio narration
  final int? minPlayers;
  final int? maxPlayers;
  final int? playtimeMinutes;
  final DateTime createdAt;
  final DateTime updatedAt;

  const GameModel({
    required this.id,
    required this.title,
    this.description,
    this.imageUrl,
    required this.ownerId,
    this.rulebookImageUrls = const [],
    this.rulebookSummary,
    this.rulebookAudioUrl,
    this.minPlayers,
    this.maxPlayers,
    this.playtimeMinutes,
    required this.createdAt,
    required this.updatedAt,
  });

  // Create GameModel from Firestore document
  factory GameModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return GameModel(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'],
      imageUrl: data['imageUrl'],
      ownerId: data['ownerId'] ?? '',
      rulebookImageUrls: List<String>.from(data['rulebookImageUrls'] ?? []),
      rulebookSummary: data['rulebookSummary'],
      rulebookAudioUrl: data['rulebookAudioUrl'],
      minPlayers: data['minPlayers'],
      maxPlayers: data['maxPlayers'],
      playtimeMinutes: data['playtimeMinutes'],
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  // Convert GameModel to Firestore document
  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
      'ownerId': ownerId,
      'rulebookImageUrls': rulebookImageUrls,
      'rulebookSummary': rulebookSummary,
      'rulebookAudioUrl': rulebookAudioUrl,
      'minPlayers': minPlayers,
      'maxPlayers': maxPlayers,
      'playtimeMinutes': playtimeMinutes,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }

  // Check if a user is the owner
  bool isOwner(String userId) => ownerId == userId;

  // Create a copy with updated fields
  GameModel copyWith({
    String? id,
    String? title,
    String? description,
    String? imageUrl,
    String? ownerId,
    List<String>? rulebookImageUrls,
    String? rulebookSummary,
    String? rulebookAudioUrl,
    int? minPlayers,
    int? maxPlayers,
    int? playtimeMinutes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return GameModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      ownerId: ownerId ?? this.ownerId,
      rulebookImageUrls: rulebookImageUrls ?? this.rulebookImageUrls,
      rulebookSummary: rulebookSummary ?? this.rulebookSummary,
      rulebookAudioUrl: rulebookAudioUrl ?? this.rulebookAudioUrl,
      minPlayers: minPlayers ?? this.minPlayers,
      maxPlayers: maxPlayers ?? this.maxPlayers,
      playtimeMinutes: playtimeMinutes ?? this.playtimeMinutes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        imageUrl,
        ownerId,
        rulebookImageUrls,
        rulebookSummary,
        rulebookAudioUrl,
        minPlayers,
        maxPlayers,
        playtimeMinutes,
        createdAt,
        updatedAt,
      ];
}

