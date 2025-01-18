import 'package:flutter_riverpod/flutter_riverpod.dart';

class SignUpProvider extends StateNotifier<Map<String, String>> {
  SignUpProvider() : super({'countryCode': '🇰🇪 +254', 'phone': ''});

  // Method to update the country code
  void updateCountryCode(String newCode) {
    state = {...state, 'countryCode': newCode};
  }

  void updateEmail(String email) {
    state = {...state, 'email': email};
  }

  // Method to update the phone number
  void updatePhoneNumber(String phoneNumber) {
    state = {...state, 'phone': phoneNumber};
  }

  // Method to check if the form is valid
  bool isFormValid() {
    return state['countryCode']!.isNotEmpty &&
        state['phone']!.isNotEmpty &&
        state['phone']!.length >= 8;
  }
}

final signUpProvider =
    StateNotifierProvider<SignUpProvider, Map<String, String>>(
  (ref) => SignUpProvider(),
);
