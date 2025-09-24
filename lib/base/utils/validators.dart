/// Class containing all validation for form fields.
class Validators {
  Validators._();

  /// Checks if field is empty or null and return message.
  ///
  /// if [message] is null returns default message 'This field cannot be empty'
  static String? notEmptyOrNull({
    String? message,
    required String? value,
  }) {
    if (value == null || value.isEmpty) {
      return message ?? "This field cannot be empty.";
    }
    return null;
  }

  /// Checks [value]'s minimum count and returns string if its less than
  /// [minCount]
  static String? minCount({
    String? message,
    required int minCount,
    required String? value,
  }) {
    if (value == null || value.isEmpty) {
      return message ?? "This field cannot be empty.";
    }
    if ((value.length) < minCount) {
      return message ?? "Must be atleast $minCount characters.";
    }
    return null;
  }

  /// Checks [value]'s maximum count and returns string if its more than
  /// [maxCount]
  static String? maxCount({
    String? message,
    required int maxCount,
    required String? value,
  }) {
    if (value == null || value.isEmpty) {
      return message ?? "This field cannot be empty.";
    }
    if ((value.length) > maxCount) {
      return message ?? "Must be less than $maxCount characters.";
    }
    return null;
  }

  /// Multiple validation. Takes in list of nullable string as input and returns
  /// first string.
  ///
  /// E.g: I want 'must be not empty' and 'minCount' validation
  ///
  /// ```dart
  /// validator: (value) => Validators.list(
  ///   validationList: [
  ///     Validators.notEmptyOrNull(value: value),
  ///     Validators.minCount(minCount: 3, value: value),
  ///   ],
  /// )
  /// ```
  static String? list({required List<String?> validationList}) {
    String? errorMessage;

    for (var element in validationList) {
      if (element != null) {
        errorMessage = element;
        break;
      }
    }
    return errorMessage;
  }

  /// Checks if field is empty or null or is invalid email format
  ///  and return message.
  ///
  /// if [message] is null returns default message 'This field cannot be empty'
  ///
  /// if email is invalid return 'Email is not valid.' message
  static String? emailValidation({
    String? emptyErrorMessage,
    required String? value,
  }) {
    if (value == null || value.isEmpty) {
      return emptyErrorMessage ?? "This field cannot be empty.";
    } else {
      final bool emailValid = RegExp(
              r"^((([A-Za-z]|\d|[!#\$%&'*\+\-\/=\?\^_`{\|}~]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])+(\.([A-Za-z]|\d|[!#\$%&'\*\+\-\/=\?\^_`{\|}~]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])+)*)|((\x22)((((\x20|\x09)*(\x0d\x0a))?(\x20|\x09)+)?(([\x01-\x08\x0b\x0c\x0e-\x1f\x7f]|\x21|[\x23-\x5b]|[\x5d-\x7e]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])|(\\([\x01-\x09\x0b\x0c\x0d-\x7f]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF]))))*(((\x20|\x09)*(\x0d\x0a))?(\x20|\x09)+)?(\x22)))@((([A-Za-z]|\d|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])|(([A-Za-z]|\d|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])([A-Za-z]|\d|-|\.|_|~|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])*([A-Za-z]|\d|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])))\.)+(([A-Za-z]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])|(([A-Za-z]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])([A-Za-z]|\d|-|\.|_|~|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])*([A-Za-z]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])))$")
          .hasMatch(value);
      return emailValid ? null : "Email is not valid.";
    }
  }

  static String? optionalEmailValidation({
    String? emptyErrorMessage,
    required String? value,
  }) {
    if (value == null || value.isEmpty) {
      return null;
    } else {
      final bool emailValid = RegExp(
              r"^((([A-Za-z]|\d|[!#\$%&'*\+\-\/=\?\^_`{\|}~]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])+(\.([A-Za-z]|\d|[!#\$%&'\*\+\-\/=\?\^_`{\|}~]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])+)*)|((\x22)((((\x20|\x09)*(\x0d\x0a))?(\x20|\x09)+)?(([\x01-\x08\x0b\x0c\x0e-\x1f\x7f]|\x21|[\x23-\x5b]|[\x5d-\x7e]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])|(\\([\x01-\x09\x0b\x0c\x0d-\x7f]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF]))))*(((\x20|\x09)*(\x0d\x0a))?(\x20|\x09)+)?(\x22)))@((([A-Za-z]|\d|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])|(([A-Za-z]|\d|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])([A-Za-z]|\d|-|\.|_|~|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])*([A-Za-z]|\d|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])))\.)+(([A-Za-z]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])|(([A-Za-z]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])([A-Za-z]|\d|-|\.|_|~|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])*([A-Za-z]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])))$")
          .hasMatch(value);
      return emailValid ? null : "Email is not valid.";
    }
  }

  // static ({bool isValid, String number}) isValidMalaysianNumber(
  //     String mMobileNumber) {
  //   var mobileNumber = mMobileNumber.replaceAll(RegExp(r"\D"), "");
  //   if (mobileNumber.length >= 9 && mobileNumber.length <= 13) {
  //     if (mobileNumber.startsWith('60')) {
  //       String trimNumber = mobileNumber.substring(2);
  //       String finalNumber = '60$trimNumber';
  //       return (isValid: true, number: finalNumber);
  //     } else if (mobileNumber.startsWith('+60')) {
  //       String trimNumber = mobileNumber.substring(3);
  //       String finalNumber = '60$trimNumber';
  //       return (isValid: true, number: finalNumber);
  //     } else if (mobileNumber.startsWith('0060')) {
  //       String trimNumber = mobileNumber.substring(4);
  //       String finalNumber = '60$trimNumber';
  //       return (isValid: true, number: finalNumber);
  //     } else if (mobileNumber.startsWith('0')) {
  //       String trimNumber = mobileNumber.substring(1);
  //       String finalNumber = '60$trimNumber';
  //       return (isValid: true, number: finalNumber);
  //     } else if (mobileNumber.length == 9 || mobileNumber.length == 10) {
  //       if (mobileNumber.startsWith("0") == true) {
  //         return (isValid: true, number: '6$mobileNumber');
  //       } else {
  //         return (isValid: true, number: '60$mobileNumber');
  //       }
  //     } else {
  //       return (isValid: false, number: mobileNumber);
  //     }
  //   } else {
  //     return (isValid: false, number: mobileNumber);
  //   }
  // }

  /// Custome phone number validation
  /// Checks if field is empty or null and return message.
  ///
  /// Checks if value starts with 60 and return message.
  ///
  /// Checks if value length is less than [minCount] and return message.
  static String? phoneNumberValidation({
    String? message,
    required int minCount,
    required String? value,
  }) {
    if (value == null || value.isEmpty) {
      return message ?? "This field cannot be empty.";
    }
    // Regex to check if value starts with 60
    final bool startWith60 = RegExp(r"^0").hasMatch(value);
    if (startWith60) {
      return "Phone number cannot start with 0";
    }
    if ((value.length) < minCount) {
      return message ?? "Must be atleast $minCount characters.";
    }
    return null;
  }

  /// Email validator for form fields.
  static String? emailValidator(String? value) {
    return emailValidation(value: value);
  }

  /// Password validator for form fields.
  /// Requires minimum 6 characters.
  static String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "Password cannot be empty.";
    }
    if (value.length < 6) {
      return "Password must be at least 6 characters.";
    }
    return null;
  }
}
