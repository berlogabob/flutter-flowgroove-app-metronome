// lib/domain/models/song.dart

import 'package:flutter/material.dart';
import 'package:flutter_metronome_app/domain/models/time_signature.dart';

/// Represents a song in the setlist or song bank.
class Song {
  final String id;
  final String ownerId;
  final String entityType; // e.g., 'BAND'
  final String entityId;   // e.g., bandId
  final String title;
  final String artist;
  final List<String> sections;
  final String key;
  final String bpm;
  final TimeSignature timeSignature;
  final String lastModifiedTimestamp; // New: For conflict resolution
  final int version;                     // New: For simple version tracking

  Song({
    required this.id,
    required this.ownerId,
    required this.entityType,
    required this.entityId,
    required this.title,
    required this.artist,
    this.sections = const [],
    required this.key,
    required this.bpm,
    this.timeSignature = TimeSignature(2, 4),
    required this.lastModifiedTimestamp,
    this.version = 0,
  });

  // Add necessary factory/copyWith methods here...
}