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
        "_Add": MessageLookupByLibrary.simpleMessage("Add"),
        "_Add32Filter": MessageLookupByLibrary.simpleMessage("Add Filter"),
        "_BOUND95OPERATION95INSTANCE95NOT95FOUND": MessageLookupByLibrary.simpleMessage("Not found."),
        "_Back": MessageLookupByLibrary.simpleMessage("Back"),
        "_CONVERSION95FAILED": m1,
        "_Create": MessageLookupByLibrary.simpleMessage("Create"),
        "_Delete": MessageLookupByLibrary.simpleMessage("Delete"),
        "_Edit": MessageLookupByLibrary.simpleMessage("Edit"),
        "_Form": MessageLookupByLibrary.simpleMessage("Form"),
        "_Form324532Dentist": MessageLookupByLibrary.simpleMessage("Form - Dentist"),
        "_Form324532Farmer": MessageLookupByLibrary.simpleMessage("Form - Farmer"),
        "_Form324532Hair32Dresser": MessageLookupByLibrary.simpleMessage("Form - Hair Dresser"),
        "_Form324532Organic32Market": MessageLookupByLibrary.simpleMessage("Form - Organic Market"),
        "_Form324532Owner32Info": MessageLookupByLibrary.simpleMessage("Form - Owner Info"),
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
        "_Menu": MessageLookupByLibrary.simpleMessage("Menu"),
        "_Menu3250": MessageLookupByLibrary.simpleMessage("Menu 2"),
        "_Menu3251": MessageLookupByLibrary.simpleMessage("Menu 3"),
        "_Menu3252": MessageLookupByLibrary.simpleMessage("Menu 4"),
        "_NOT95ACCEPTED95BY95RANGE": m8,
        "_NULL95ITEM95IS95NOT95SUPPORTED": m9,
        "_NULL95PARAMETER95ITEM95IS95NOT95SUPPORTED": m10,
        "_Name": MessageLookupByLibrary.simpleMessage("Name"),
        "_Next": MessageLookupByLibrary.simpleMessage("Next"),
        "_No32results": MessageLookupByLibrary.simpleMessage("No results"),
        "_PATTERN95VALIDATION95FAILED": m11,
        "_PERMISSION95DENIED": m12,
        "_PRECISION95VALIDATION95FAILED": m13,
        "_Please32make32sure32all32fields32are32filled32in32correctly46":
            MessageLookupByLibrary.simpleMessage("Please make sure all fields are filled in correctly."),
        "_Previous": MessageLookupByLibrary.simpleMessage("Previous"),
        "_Refresh": MessageLookupByLibrary.simpleMessage("Refresh"),
        "_Remove": MessageLookupByLibrary.simpleMessage("Remove"),
        "_SCALE95VALIDATION95FAILED": m14,
        "_Save": MessageLookupByLibrary.simpleMessage("Save"),
        "_Search": MessageLookupByLibrary.simpleMessage("Search"),
        "_Select": MessageLookupByLibrary.simpleMessage("Select"),
        "_Settings": MessageLookupByLibrary.simpleMessage("Settings"),
        "_Shops": MessageLookupByLibrary.simpleMessage("Shops"),
        "_Shops32strange3232Name32Relation": MessageLookupByLibrary.simpleMessage("Shops strange  Name Relation"),
        "_Something32went32wrong4632Please32contact32with32the32system32admins46":
            MessageLookupByLibrary.simpleMessage("Something went wrong. Please contact with the system admins."),
        "_Successful32operation": MessageLookupByLibrary.simpleMessage("Successful operation"),
        "_TOO95FEW95ITEMS": m15,
        "_TOO95FEW95PARAMETERS": m16,
        "_TOO95MANY95ITEMS": m17,
        "_TOO95MANY95PARAMETERS": m18,
        "_Table": MessageLookupByLibrary.simpleMessage("Table"),
        "_Table324532Dentists": MessageLookupByLibrary.simpleMessage("Table - Dentists"),
        "_Table324532Farmers": MessageLookupByLibrary.simpleMessage("Table - Farmers"),
        "_Table324532Hair32Dressers": MessageLookupByLibrary.simpleMessage("Table - Hair Dressers"),
        "_Table324532Owners": MessageLookupByLibrary.simpleMessage("Table - Owners"),
        "_View": MessageLookupByLibrary.simpleMessage("View"),
        "_beginWith": MessageLookupByLibrary.simpleMessage("beginWith"),
        "_called32successfully": MessageLookupByLibrary.simpleMessage("called successfully"),
        "_contain": MessageLookupByLibrary.simpleMessage("contain"),
        "_equal": MessageLookupByLibrary.simpleMessage("equal"),
        "_greaterOrEqual": MessageLookupByLibrary.simpleMessage("greaterOrEqual"),
        "_greaterThan": MessageLookupByLibrary.simpleMessage("greaterThan"),
        "_lessOrEqual": MessageLookupByLibrary.simpleMessage("lessOrEqual"),
        "_lessThan": MessageLookupByLibrary.simpleMessage("lessThan"),
        "_like": MessageLookupByLibrary.simpleMessage("like"),
        "_matches": MessageLookupByLibrary.simpleMessage("matches"),
        "_name": MessageLookupByLibrary.simpleMessage("name"),
        "_notEqual": MessageLookupByLibrary.simpleMessage("notEqual")
      };
}
