// lib/domain/models/user.dart

import 'package:flutter/material.dart';
import 'package:flutter_metronome_app/domain/models/api_error.dart';

/// Represents a core user account profile.
class User {
  final String id;
  final String email;
  final String name;
  final String photoUrl;
  final String lastModifiedTimestamp; // New: For conflict resolution
  final int version;                     // New: For simple version tracking

  User({
    required this.id,
    required this.email,
    required this.name,
    this.photoUrl = '',
    required this.lastModifiedTimestamp,
    this.version = 0,
  });

  // Add necessary factory/copyWith methods here...
}