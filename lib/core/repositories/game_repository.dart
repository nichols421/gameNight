import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/game_model.dart';

class GameRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get reference to games collection
  CollectionReference get _gamesCollection => _firestore.collection('games');

  // Create a new game
  Future<String> createGame(GameModel game) async {
    try {
      final docRef = await _gamesCollection.add(game.toFirestore());
      return docRef.id;
    } catch (e) {
      throw Exception('Failed to create game: $e');
    }
  }

  // Get a game by ID
  Future<GameModel?> getGame(String gameId) async {
    try {
      final doc = await _gamesCollection.doc(gameId).get();
      if (doc.exists) {
        return GameModel.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to get game: $e');
    }
  }

  // Update a game
  Future<void> updateGame(GameModel game) async {
    try {
      final updatedGame = game.copyWith(updatedAt: DateTime.now());
      await _gamesCollection.doc(game.id).update(updatedGame.toFirestore());
    } catch (e) {
      throw Exception('Failed to update game: $e');
    }
  }

  // Delete a game
  Future<void> deleteGame(String gameId) async {
    try {
      await _gamesCollection.doc(gameId).delete();
    } catch (e) {
      throw Exception('Failed to delete game: $e');
    }
  }

  // Get all games owned by a user
  Future<List<GameModel>> getUserGames(String userId) async {
    try {
      final querySnapshot = await _gamesCollection
          .where('ownerId', isEqualTo: userId)
          .orderBy('title')
          .get();
      
      return querySnapshot.docs
          .map((doc) => GameModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to get user games: $e');
    }
  }

  // Search games by title
  Future<List<GameModel>> searchGamesByTitle(String searchTerm) async {
    try {
      final querySnapshot = await _gamesCollection
          .where('title', isGreaterThanOrEqualTo: searchTerm)
          .where('title', isLessThan: '${searchTerm}z')
          .limit(20)
          .get();
      
      return querySnapshot.docs
          .map((doc) => GameModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to search games: $e');
    }
  }

  // Add rulebook image URL
  Future<void> addRulebookImage(String gameId, String imageUrl) async {
    try {
      await _gamesCollection.doc(gameId).update({
        'rulebookImageUrls': FieldValue.arrayUnion([imageUrl]),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception('Failed to add rulebook image: $e');
    }
  }

  // Remove rulebook image URL
  Future<void> removeRulebookImage(String gameId, String imageUrl) async {
    try {
      await _gamesCollection.doc(gameId).update({
        'rulebookImageUrls': FieldValue.arrayRemove([imageUrl]),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception('Failed to remove rulebook image: $e');
    }
  }

  // Update rulebook summary
  Future<void> updateRulebookSummary(
      String gameId, String summary, String? audioUrl) async {
    try {
      await _gamesCollection.doc(gameId).update({
        'rulebookSummary': summary,
        'rulebookAudioUrl': audioUrl,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception('Failed to update rulebook summary: $e');
    }
  }

  // Stream game data (real-time updates)
  Stream<GameModel?> streamGame(String gameId) {
    return _gamesCollection.doc(gameId).snapshots().map((doc) {
      if (doc.exists) {
        return GameModel.fromFirestore(doc);
      }
      return null;
    });
  }

  // Stream all games for a user
  Stream<List<GameModel>> streamUserGames(String userId) {
    return _gamesCollection
        .where('ownerId', isEqualTo: userId)
        .orderBy('title')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => GameModel.fromFirestore(doc)).toList();
    });
  }

  // Get games by multiple IDs (for game night games)
  Future<List<GameModel>> getGamesByIds(List<String> gameIds) async {
    if (gameIds.isEmpty) return [];
    
    try {
      // Firestore has a limit of 10 items for 'in' queries
      // So we need to batch the requests if there are more than 10 IDs
      final List<GameModel> games = [];
      
      for (var i = 0; i < gameIds.length; i += 10) {
        final batch = gameIds.skip(i).take(10).toList();
        final querySnapshot = await _gamesCollection
            .where(FieldPath.documentId, whereIn: batch)
            .get();
        
        games.addAll(
          querySnapshot.docs.map((doc) => GameModel.fromFirestore(doc)),
        );
      }
      
      return games;
    } catch (e) {
      throw Exception('Failed to get games by IDs: $e');
    }
  }

  // Check if user owns a game
  Future<bool> isOwner(String gameId, String userId) async {
    try {
      final game = await getGame(gameId);
      return game?.isOwner(userId) ?? false;
    } catch (e) {
      throw Exception('Failed to check ownership: $e');
    }
  }
}

