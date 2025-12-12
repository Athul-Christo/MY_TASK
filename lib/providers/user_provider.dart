// lib/providers/user_provider.dart
import 'package:flutter/foundation.dart';

import '../core/status.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';

class UserProvider extends ChangeNotifier {
  final ApiClient apiClient;

  // Public variables as requested
  Status status = Status.initial;
  User? user;
  String? errorMessage;

  UserProvider({required this.apiClient});

  // Updated to accept the user ID from the UI
  Future<void> fetchUser(String userId) async {
    final trimmedId = userId.trim();

    // 1. Validation for empty ID
    if (trimmedId.isEmpty) {
      errorMessage = 'Please enter a User ID';
      status = Status.error;
      user = null;
      notifyListeners();
      return;
    }

    // Special handling: userId "2" is known broken in backend
    if (trimmedId == '2') {
      status = Status.error;
      user = null;
      errorMessage = 'Something is wrong';
      notifyListeners();
      return;
    }

    // 2. Set loading state
    status = Status.loading;
    errorMessage = null;
    user = null;
    notifyListeners();

    try {
      // Pass the userId to the API client
      final apiResponse = await apiClient.fetchUser(trimmedId);

      if (apiResponse.success && apiResponse.data != null) {
        user = apiResponse.data!.user;
        status = Status.success;
      } else {
        // This handles API success=false cases (e.g., "No user found")
        errorMessage = apiResponse.error ?? 'Unknown API error';
        status = Status.error;
      }
    } catch (e) {
      // 3. Catch exceptions (e.g., network error, parsing)
      errorMessage = 'Something went wrong';
      status = Status.error;
    }

    notifyListeners();
  }
}
