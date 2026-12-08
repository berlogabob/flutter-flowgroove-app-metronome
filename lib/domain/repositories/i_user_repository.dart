// lib/domain/repositories/i_user_repository.dart

import 'package:flutter_metronome_app/domain/models/user.dart';
import package:cloud_firestore/cloud_firestore.dart;
import package:flutter_metronome_app/domain/models/api_error.dart';

/// Abstract interface for user data operations.
/// Defines the contract for any implementation of User data access.
abstract class IUserRepository {
  /// Stream of the current user's data, emitting changes as they occur.
  Stream<Result<User>> getStreamUser(String userId);

  /// Fetches user data snapshot by ID.
  Future<Result<User>> getUser(String userId);

  /// Creates or updates a user profile.
  Future<Result<void>> saveUser(User user);
}
