// lib/domain/models/api_error.dart

class ApiError {
  enum category {
    // General server/system errors
    server,
    // Business logic errors (e.g., insufficient roles, invalid date)
    logic,
    // Data access errors (e.g., resource not found, permission denied)
    failure,
    // Conflict errors specifically for version control
    conflict
  }

  final String message;
  final ApiError.category category;
  final String fieldPath; // Optional: helpful for UI feedback

  // Constructor for general errors
  ApiError(this.message, this.category, {this.fieldPath = ''});

  // Static factory methods for convenience
  static ApiError serverFailure(String message) {
    return ApiError(message, ApiError.category.server);
  }

  static ApiError conflict(String message, String fieldPath) {
    return ApiError(message, ApiError.category.conflict, fieldPath: fieldPath);
  }
}
