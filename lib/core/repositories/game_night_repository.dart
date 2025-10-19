import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/game_night_model.dart';

class GameNightRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get reference to game_nights collection
  CollectionReference get _gameNightsCollection =>
      _firestore.collection('game_nights');

  // Create a new game night
  Future<String> createGameNight(GameNightModel gameNight) async {
    try {
      final docRef = await _gameNightsCollection.add(gameNight.toFirestore());
      return docRef.id;
    } catch (e) {
      throw Exception('Failed to create game night: $e');
    }
  }

  // Get a game night by ID
  Future<GameNightModel?> getGameNight(String gameNightId) async {
    try {
      final doc = await _gameNightsCollection.doc(gameNightId).get();
      if (doc.exists) {
        return GameNightModel.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to get game night: $e');
    }
  }

  // Update a game night
  Future<void> updateGameNight(GameNightModel gameNight) async {
    try {
      final updatedGameNight = gameNight.copyWith(updatedAt: DateTime.now());
      await _gameNightsCollection
          .doc(gameNight.id)
          .update(updatedGameNight.toFirestore());
    } catch (e) {
      throw Exception('Failed to update game night: $e');
    }
  }

  // Delete a game night
  Future<void> deleteGameNight(String gameNightId) async {
    try {
      await _gameNightsCollection.doc(gameNightId).delete();
    } catch (e) {
      throw Exception('Failed to delete game night: $e');
    }
  }

  // Get all game nights for a user (as admin or member)
  Future<List<GameNightModel>> getUserGameNights(String userId) async {
    try {
      // Get game nights where user is admin
      final adminQuery = await _gameNightsCollection
          .where('adminId', isEqualTo: userId)
          .get();

      // Get game nights where user is a member
      final memberQuery = await _gameNightsCollection
          .where('memberIds', arrayContains: userId)
          .get();

      // Combine and deduplicate results
      final gameNightIds = <String>{};
      final gameNights = <GameNightModel>[];

      for (final doc in [...adminQuery.docs, ...memberQuery.docs]) {
        if (!gameNightIds.contains(doc.id)) {
          gameNightIds.add(doc.id);
          gameNights.add(GameNightModel.fromFirestore(doc));
        }
      }

      return gameNights;
    } catch (e) {
      throw Exception('Failed to get user game nights: $e');
    }
  }

  // Add a member to a game night
  Future<void> addMember(String gameNightId, String userId) async {
    try {
      await _gameNightsCollection.doc(gameNightId).update({
        'memberIds': FieldValue.arrayUnion([userId]),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception('Failed to add member: $e');
    }
  }

  // Remove a member from a game night
  Future<void> removeMember(String gameNightId, String userId) async {
    try {
      await _gameNightsCollection.doc(gameNightId).update({
        'memberIds': FieldValue.arrayRemove([userId]),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception('Failed to remove member: $e');
    }
  }

  // Add an event to a game night
  Future<void> addEvent(String gameNightId, String eventId) async {
    try {
      await _gameNightsCollection.doc(gameNightId).update({
        'eventIds': FieldValue.arrayUnion([eventId]),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception('Failed to add event: $e');
    }
  }

  // Remove an event from a game night
  Future<void> removeEvent(String gameNightId, String eventId) async {
    try {
      await _gameNightsCollection.doc(gameNightId).update({
        'eventIds': FieldValue.arrayRemove([eventId]),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception('Failed to remove event: $e');
    }
  }

  // Stream game night data (real-time updates)
  Stream<GameNightModel?> streamGameNight(String gameNightId) {
    return _gameNightsCollection.doc(gameNightId).snapshots().map((doc) {
      if (doc.exists) {
        return GameNightModel.fromFirestore(doc);
      }
      return null;
    });
  }

  // Stream all game nights for a user
  Stream<List<GameNightModel>> streamUserGameNights(String userId) {
    // Note: This streams game nights where user is admin
    // For member-based streaming, you'd need a separate query or combine streams
    return _gameNightsCollection
        .where('adminId', isEqualTo: userId)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => GameNightModel.fromFirestore(doc))
          .toList();
    });
  }

  // Check if user has access to a game night
  Future<bool> hasAccess(String gameNightId, String userId) async {
    try {
      final gameNight = await getGameNight(gameNightId);
      if (gameNight == null) return false;
      
      return gameNight.isAdmin(userId) || gameNight.isMember(userId);
    } catch (e) {
      throw Exception('Failed to check access: $e');
    }
  }

  // Get game nights by admin
  Future<List<GameNightModel>> getGameNightsByAdmin(String adminId) async {
    try {
      final querySnapshot = await _gameNightsCollection
          .where('adminId', isEqualTo: adminId)
          .get();
      
      return querySnapshot.docs
          .map((doc) => GameNightModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to get game nights by admin: $e');
    }
  }
}

