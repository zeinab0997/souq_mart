class ValidatorManager{

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'Email is required';
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}').hasMatch(value)) {
      return 'Enter a valid email';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Password is required';
    if (value.length < 8) return 'Password must be at least 8 characters';
    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.isEmpty) return 'Name is required';
    if (value.length < 4) return 'Name must be at least 4 characters';

    return null;
  }

  static String? validateEgyptianPhone(String? value) {
    if (value == null || value.isEmpty) return 'Phone number is required';

    final pattern = RegExp(r'^(010|011|012|015)[0-9]{8}$');

    if (!pattern.hasMatch(value)) return 'Enter a valid mobile number';

    return null;
  }

}