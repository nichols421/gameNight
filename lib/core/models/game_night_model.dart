import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

class GameNightModel extends Equatable {
  final String id;
  final String name;
  final String adminId;
  final String? schedule; // Cron-like schedule string (e.g., "Every Saturday 7PM")
  final String? baseLocation;
  final List<String> memberIds; // List of user IDs who are members
  final List<String> eventIds; // List of event IDs for this game night
  final DateTime createdAt;
  final DateTime updatedAt;

  const GameNightModel({
    required this.id,
    required this.name,
    required this.adminId,
    this.schedule,
    this.baseLocation,
    this.memberIds = const [],
    this.eventIds = const [],
    required this.createdAt,
    required this.updatedAt,
  });

  // Create GameNightModel from Firestore document
  factory GameNightModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return GameNightModel(
      id: doc.id,
      name: data['name'] ?? '',
      adminId: data['adminId'] ?? '',
      schedule: data['schedule'],
      baseLocation: data['baseLocation'],
      memberIds: List<String>.from(data['memberIds'] ?? []),
      eventIds: List<String>.from(data['eventIds'] ?? []),
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  // Convert GameNightModel to Firestore document
  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'adminId': adminId,
      'schedule': schedule,
      'baseLocation': baseLocation,
      'memberIds': memberIds,
      'eventIds': eventIds,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }

  // Check if a user is the admin
  bool isAdmin(String userId) => adminId == userId;

  // Check if a user is a member
  bool isMember(String userId) => memberIds.contains(userId) || isAdmin(userId);

  // Create a copy with updated fields
  GameNightModel copyWith({
    String? id,
    String? name,
    String? adminId,
    String? schedule,
    String? baseLocation,
    List<String>? memberIds,
    List<String>? eventIds,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return GameNightModel(
      id: id ?? this.id,
      name: name ?? this.name,
      adminId: adminId ?? this.adminId,
      schedule: schedule ?? this.schedule,
      baseLocation: baseLocation ?? this.baseLocation,
      memberIds: memberIds ?? this.memberIds,
      eventIds: eventIds ?? this.eventIds,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        adminId,
        schedule,
        baseLocation,
        memberIds,
        eventIds,
        createdAt,
        updatedAt,
      ];
}

