// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "appTitle": MessageLookupByLibrary.simpleMessage("News App"),
    "atLeast8Chars": MessageLookupByLibrary.simpleMessage(
      "Password must be at least 8 characters",
    ),
    "continueWithGoogle": MessageLookupByLibrary.simpleMessage(
      "Continue with Google",
    ),
    "email": MessageLookupByLibrary.simpleMessage("Email"),
    "enterEmail": MessageLookupByLibrary.simpleMessage("Enter your email"),
    "home": MessageLookupByLibrary.simpleMessage("Home"),
    "includeNumber": MessageLookupByLibrary.simpleMessage(
      "Include at least one number",
    ),
    "includeUppercase": MessageLookupByLibrary.simpleMessage(
      "Include at least one uppercase letter",
    ),
    "login": MessageLookupByLibrary.simpleMessage("Login"),
    "logout": MessageLookupByLibrary.simpleMessage("Logout"),
    "password": MessageLookupByLibrary.simpleMessage("Password"),
    "passwordMatch": MessageLookupByLibrary.simpleMessage(
      "Passwords must match",
    ),
    "profile": MessageLookupByLibrary.simpleMessage("Profile"),
    "repeatPassword": MessageLookupByLibrary.simpleMessage("Repeat Password"),
    "resetPassword": MessageLookupByLibrary.simpleMessage("Reset Password"),
    "send": MessageLookupByLibrary.simpleMessage("Send"),
    "settings": MessageLookupByLibrary.simpleMessage("Settings"),
    "signUpScreen": MessageLookupByLibrary.simpleMessage("Sign Up Screen"),
    "signup": MessageLookupByLibrary.simpleMessage("Sign Up"),
  };
}
