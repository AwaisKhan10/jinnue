import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jiinue/models/app_state.dart';
import 'package:jiinue/utils/enums.dart';

// App Provider
class AppStateProvider extends StateNotifier<AppStateModel> {
  AppStateProvider() : super(AppStateModel(state: AppState.idle));

  void setLoading() {
    state = AppStateModel(state: AppState.loading);
  }

  void setSuccess(String message) {
    state = AppStateModel(state: AppState.success, message: message);
  }

  void setError(String message) {
    state = AppStateModel(state: AppState.error, message: message);
  }

  void setIdle() {
    state = AppStateModel(state: AppState.idle);
  }
}

// Define the provider for AppStateProvider
final appProvider = StateNotifierProvider<AppStateProvider, AppStateModel>(
  (ref) => AppStateProvider(),
);
