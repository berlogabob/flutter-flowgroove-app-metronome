// lib/domain/models/setlist.dart

import 'package:flutter/material.dart';
import 'package:flutter_metronome_app/domain/models/song.dart';
import 'package:flutter_metronome_app/domain/models/user.dart';

/// Represents a performance setlist.
class Setlist {
  final String id;
  final String ownerId;
  final String entityType; // e.g., 'BAND' or 'USER'
  final String entityId;   // e.g., bandId or userId
  final String title;
  final DateTime date;
  final String location;
  final List<Assignment>? assignments; // Assignments for the setlist
  final List<Song>? songs;          // List of songs in the setlist
  final String lastModifiedTimestamp; // Use server timestamp for conflict resolution

  Setlist({
    required this.id,
    required this.ownerId,
    required this.entityType,
    required this.entityId,
    required this.title,
    required this.date,
    required this.location,
    this.assignments,
    this.songs,
    this.lastModifiedTimestamp,
  });

  // Helper factory or copyWith method will be needed for updates...
  // (Skipping full implementation detail here, focusing on the model change)
}