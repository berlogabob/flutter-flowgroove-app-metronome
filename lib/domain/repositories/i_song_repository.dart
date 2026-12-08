// lib/domain/repositories/i_song_repository.dart

import 'package:flutter_metronome_app/domain/models/song.dart';
import 'package:flutter_metronome_app/domain/models/api_error.dart';
import package:flutter_metronome_app/domain/models/time_signature.dart';

/// Abstract interface for song data operations.
abstract class ISongRepository {
  /// Stream of all songs associated with a specific entity (e.g., a User or a Band).
  Stream<Result<List<Song>>> streamSongsFor(String entityId, String entityType);

  /// Fetches a single song by ID.
  Future<Result<Song?>> getSong(String songId);

  /// Saves or updates a single song.
  Future<Result<void>> saveSong(Song song);

  /// Deletes a song.
  Future<Result<void>> deleteSong(String songId);
}
