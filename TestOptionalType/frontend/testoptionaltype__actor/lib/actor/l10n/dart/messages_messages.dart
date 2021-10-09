// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a messages locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'messages';

  static m0(actor) => "User not exists or disabled.";

  static m1(feature, value) => "Conversion failed.";

  static m2(exception) => "Internal server error.";

  static m3(feature) => "Invalid content.";

  static m4(feature, maxLength, value) => "Value is too long.";

  static m5(feature) => "Missing required attribute.";

  static m6(feature) => "Missing required parameter.";

  static m7(feature) => "Missing required relation.";

  static m8(identifier, signedIdentifier) => "Invalid reference.";

  static m9(feature) => "Null item is not supported.";

  static m10(feature) => "Null item is not supported.";

  static m11(feature, pattern, value) => "Value does not match pattern.";

  static m12(missingPrivileges, modelElement) => "Permission denied.";

  static m13(feature, precision, value) => "Too many digits.";

  static m14(feature, precision, scale, value) => "Invalid scale.";

  static m15(feature, size) => "Too few items in relation.";

  static m16(feature, size) => "Too few items in parameter.";

  static m17(feature, size) => "Too many items in relation.";

  static m18(feature, size) => "Too many items in parameter.";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static _notInlinedMessages(_) => <String, Function>{
        "_ACCESS95DENIED": MessageLookupByLibrary.simpleMessage("Access denied."),
        "_ACCESS95DENIED95FOR95INSTANCE95OF95BOUND95OPERATION": MessageLookupByLibrary.simpleMessage("Access denied."),
        "_ACCESS95DENIED95INVALID95TYPE": MessageLookupByLibrary.simpleMessage("Access denied."),
        "_ACCESS95TOKEN95EXPIRED": MessageLookupByLibrary.simpleMessage("Token expired."),
        "_API95URL": MessageLookupByLibrary.simpleMessage("API URL"),
        "_AUTHENTICATED95ENTITY95NOT95FOUND": m0,
        "_AUTHENTICATION95REQUIRED": MessageLookupByLibrary.simpleMessage("Authentication required."),
        "_Account32Entities": MessageLookupByLibrary.simpleMessage("Account Entities"),
        "_Add": MessageLookupByLibrary.simpleMessage("Add"),
        "_Add32Filter": MessageLookupByLibrary.simpleMessage("Add Filter"),
        "_Address": MessageLookupByLibrary.simpleMessage("Address"),
        "_BOUND95OPERATION95INSTANCE95NOT95FOUND": MessageLookupByLibrary.simpleMessage("Not found."),
        "_Back": MessageLookupByLibrary.simpleMessage("Back"),
        "_Balance": MessageLookupByLibrary.simpleMessage("Balance"),
        "_Bank": MessageLookupByLibrary.simpleMessage("Bank"),
        "_Bank32Accounts": MessageLookupByLibrary.simpleMessage("Bank Accounts"),
        "_Bank32Entities": MessageLookupByLibrary.simpleMessage("Bank Entities"),
        "_Bank32Name": MessageLookupByLibrary.simpleMessage("Bank Name"),
        "_Banks": MessageLookupByLibrary.simpleMessage("Banks"),
        "_CONVERSION95FAILED": m1,
        "_Companies": MessageLookupByLibrary.simpleMessage("Companies"),
        "_Company32Entities": MessageLookupByLibrary.simpleMessage("Company Entities"),
        "_Create": MessageLookupByLibrary.simpleMessage("Create"),
        "_Credit": MessageLookupByLibrary.simpleMessage("Credit"),
        "_Delete": MessageLookupByLibrary.simpleMessage("Delete"),
        "_Deposit": MessageLookupByLibrary.simpleMessage("Deposit"),
        "_Edit": MessageLookupByLibrary.simpleMessage("Edit"),
        "_Form": MessageLookupByLibrary.simpleMessage("Form"),
        "_Form324532Bank": MessageLookupByLibrary.simpleMessage("Form - Bank"),
        "_Form324532Bank32Account": MessageLookupByLibrary.simpleMessage("Form - Bank Account"),
        "_Form324532Bank32Account32Info": MessageLookupByLibrary.simpleMessage("Form - Bank Account Info"),
        "_Form324532Bank32Info": MessageLookupByLibrary.simpleMessage("Form - Bank Info"),
        "_Form324532Company": MessageLookupByLibrary.simpleMessage("Form - Company"),
        "_Form324532Company32Info": MessageLookupByLibrary.simpleMessage("Form - Company Info"),
        "_INTERNAL95SERVER95ERROR": m2,
        "_INVALID95CONTENT": m3,
        "_INVALID95IDENTIFIER": MessageLookupByLibrary.simpleMessage("Invalid identifier."),
        "_Login": MessageLookupByLibrary.simpleMessage("Login"),
        "_Logout": MessageLookupByLibrary.simpleMessage("Logout"),
        "_MAX95LENGTH95VALIDATION95FAILED": m4,
        "_MISSING95IDENTIFIER95OF95BOUND95OPERATION": MessageLookupByLibrary.simpleMessage("Missing object ID of operation."),
        "_MISSING95REQUIRED95ATTRIBUTE": m5,
        "_MISSING95REQUIRED95PARAMETER": m6,
        "_MISSING95REQUIRED95RELATION": m7,
        "_Main32Account": MessageLookupByLibrary.simpleMessage("Main Account"),
        "_Main32Bank32Account": MessageLookupByLibrary.simpleMessage("Main Bank Account"),
        "_NOT95ACCEPTED95BY95RANGE": m8,
        "_NULL95ITEM95IS95NOT95SUPPORTED": m9,
        "_NULL95PARAMETER95ITEM95IS95NOT95SUPPORTED": m10,
        "_Name": MessageLookupByLibrary.simpleMessage("Name"),
        "_Name32And32Address": MessageLookupByLibrary.simpleMessage("Name And Address"),
        "_Name32And32Reg32Number": MessageLookupByLibrary.simpleMessage("Name And Reg Number"),
        "_Next": MessageLookupByLibrary.simpleMessage("Next"),
        "_No32results": MessageLookupByLibrary.simpleMessage("No results"),
        "_Number": MessageLookupByLibrary.simpleMessage("Number"),
        "_PATTERN95VALIDATION95FAILED": m11,
        "_PERMISSION95DENIED": m12,
        "_PRECISION95VALIDATION95FAILED": m13,
        "_Please32make32sure32all32fields32are32filled32in32correctly46":
            MessageLookupByLibrary.simpleMessage("Please make sure all fields are filled in correctly."),
        "_Previous": MessageLookupByLibrary.simpleMessage("Previous"),
        "_Refresh": MessageLookupByLibrary.simpleMessage("Refresh"),
        "_Reg32Number": MessageLookupByLibrary.simpleMessage("Reg Number"),
        "_Remove": MessageLookupByLibrary.simpleMessage("Remove"),
        "_SCALE95VALIDATION95FAILED": m14,
        "_Save": MessageLookupByLibrary.simpleMessage("Save"),
        "_Search": MessageLookupByLibrary.simpleMessage("Search"),
        "_Select": MessageLookupByLibrary.simpleMessage("Select"),
        "_Settings": MessageLookupByLibrary.simpleMessage("Settings"),
        "_Something32went32wrong4632Please32contact32with32the32system32admins46":
            MessageLookupByLibrary.simpleMessage("Something went wrong. Please contact with the system admins."),
        "_Successful32operation": MessageLookupByLibrary.simpleMessage("Successful operation"),
        "_TOO95FEW95ITEMS": m15,
        "_TOO95FEW95PARAMETERS": m16,
        "_TOO95MANY95ITEMS": m17,
        "_TOO95MANY95PARAMETERS": m18,
        "_Table": MessageLookupByLibrary.simpleMessage("Table"),
        "_Table324532Bank": MessageLookupByLibrary.simpleMessage("Table - Bank"),
        "_Table324532Bank32Accounts": MessageLookupByLibrary.simpleMessage("Table - Bank Accounts"),
        "_Table324532Banks": MessageLookupByLibrary.simpleMessage("Table - Banks"),
        "_Table324532Companies": MessageLookupByLibrary.simpleMessage("Table - Companies"),
        "_Table324532E32Accounts": MessageLookupByLibrary.simpleMessage("Table - E Accounts"),
        "_Table324532E32Banks": MessageLookupByLibrary.simpleMessage("Table - E Banks"),
        "_Table324532E32Companies": MessageLookupByLibrary.simpleMessage("Table - E Companies"),
        "_Table324532Main32Bank32Account": MessageLookupByLibrary.simpleMessage("Table - Main Bank Account"),
        "_Unselect": MessageLookupByLibrary.simpleMessage("Unselect"),
        "_View": MessageLookupByLibrary.simpleMessage("View"),
        "_Withdrawal": MessageLookupByLibrary.simpleMessage("Withdrawal"),
        "_address": MessageLookupByLibrary.simpleMessage("address"),
        "_balance": MessageLookupByLibrary.simpleMessage("balance"),
        "_bankName": MessageLookupByLibrary.simpleMessage("bankName"),
        "_beginWith": MessageLookupByLibrary.simpleMessage("beginWith"),
        "_called32successfully": MessageLookupByLibrary.simpleMessage("called successfully"),
        "_contain": MessageLookupByLibrary.simpleMessage("contain"),
        "_credit": MessageLookupByLibrary.simpleMessage("credit"),
        "_deposit": MessageLookupByLibrary.simpleMessage("deposit"),
        "_equal": MessageLookupByLibrary.simpleMessage("equal"),
        "_equals": MessageLookupByLibrary.simpleMessage("equals"),
        "_greaterOrEqual": MessageLookupByLibrary.simpleMessage("greaterOrEqual"),
        "_greaterThan": MessageLookupByLibrary.simpleMessage("greaterThan"),
        "_lessOrEqual": MessageLookupByLibrary.simpleMessage("lessOrEqual"),
        "_lessThan": MessageLookupByLibrary.simpleMessage("lessThan"),
        "_like": MessageLookupByLibrary.simpleMessage("like"),
        "_matches": MessageLookupByLibrary.simpleMessage("matches"),
        "_name": MessageLookupByLibrary.simpleMessage("name"),
        "_nameAndAddress": MessageLookupByLibrary.simpleMessage("nameAndAddress"),
        "_nameAndRegNumber": MessageLookupByLibrary.simpleMessage("nameAndRegNumber"),
        "_notEqual": MessageLookupByLibrary.simpleMessage("notEqual"),
        "_number": MessageLookupByLibrary.simpleMessage("number"),
        "_regNumber": MessageLookupByLibrary.simpleMessage("regNumber"),
        "_withdrawal": MessageLookupByLibrary.simpleMessage("withdrawal")
      };
}
