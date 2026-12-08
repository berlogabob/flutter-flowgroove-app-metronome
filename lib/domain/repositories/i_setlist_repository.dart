// lib/domain/repositories/i_setlist_repository.dart

import 'package:flutter_metronome_app/domain/models/setlist.dart';
import 'package:flutter_metronome_app/domain/models/api_error.dart';

/**
 * Abstract interface for Setlist data operations.
 * Defines the contract for managing event setlists created for performances.
 */
abstract class ISetlistRepository {
  /// Stream of setlists for a specific entity (e.g., a Band or User).
  Stream<Result<List<Setlist>>> streamSetlistsFor(String entityId, String entityType);

  /// Fetches a single setlist by ID.
  Future<Result<Setlist?>> getSetlist(String setlistId);

  /// Creates or updates a setlist.
  /// NOTE: This method will be subject to optimization via Event Sourcing (Phase 2).
  Future<Result<void>> saveSetlist(Setlist setlist);

  /// Deletes a setlist.
  Future<Result<void>> deleteSetlist(String setlistId);
}
