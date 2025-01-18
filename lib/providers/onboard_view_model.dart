import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jiinue/utils/constants/app_assets.dart';

class OnBoardState {
  final String selectedLanguage;
  final List<Map<String, String>> languages;

  OnBoardState({
    required this.selectedLanguage,
    required this.languages,
  });

  OnBoardState copyWith({
    String? selectedLanguage,
    List<Map<String, String>>? languages,
  }) {
    return OnBoardState(
      selectedLanguage: selectedLanguage ?? this.selectedLanguage,
      languages: languages ?? this.languages,
    );
  }
}

class OnBoardViewModel extends StateNotifier<OnBoardState> {
  OnBoardViewModel()
      : super(OnBoardState(
          selectedLanguage: 'en',
          languages: [
            {'fullname': 'English', 'name': 'en', 'flag': AppAssets.english},
            {'fullname': 'Kenya', 'name': 'sw', 'flag': AppAssets.kenya},
            {'fullname': 'France', 'name': 'fr', 'flag': AppAssets.french},
            {'fullname': 'German', 'name': 'de', 'flag': AppAssets.german},
            {'fullname': 'Spain', 'name': 'es', 'flag': AppAssets.spanish},
          ],
        ));

  void updateSelectedLanguage(String newLanguage) {
    state = state.copyWith(selectedLanguage: newLanguage);
  }
}

final onbaordViewModel =
    StateNotifierProvider<OnBoardViewModel, OnBoardState>((ref) {
  return OnBoardViewModel();
});
