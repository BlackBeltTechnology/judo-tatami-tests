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
        "_Area": MessageLookupByLibrary.simpleMessage("Area"),
        "_BOUND95OPERATION95INSTANCE95NOT95FOUND": MessageLookupByLibrary.simpleMessage("Not found."),
        "_Back": MessageLookupByLibrary.simpleMessage("Back"),
        "_Back32Door": MessageLookupByLibrary.simpleMessage("Back Door"),
        "_Blue": MessageLookupByLibrary.simpleMessage("Blue"),
        "_Built": MessageLookupByLibrary.simpleMessage("Built"),
        "_CONVERSION95FAILED": m1,
        "_Colours": MessageLookupByLibrary.simpleMessage("Colours"),
        "_Create": MessageLookupByLibrary.simpleMessage("Create"),
        "_Delete": MessageLookupByLibrary.simpleMessage("Delete"),
        "_Doors": MessageLookupByLibrary.simpleMessage("Doors"),
        "_Edit": MessageLookupByLibrary.simpleMessage("Edit"),
        "_Feedback32Allowed": MessageLookupByLibrary.simpleMessage("Feedback Allowed"),
        "_Form": MessageLookupByLibrary.simpleMessage("Form"),
        "_Form324532Colour32Info": MessageLookupByLibrary.simpleMessage("Form - Colour Info"),
        "_Form324532Door32Info": MessageLookupByLibrary.simpleMessage("Form - Door Info"),
        "_Form324532Furniture32Info": MessageLookupByLibrary.simpleMessage("Form - Furniture Info"),
        "_Form324532Room32Info": MessageLookupByLibrary.simpleMessage("Form - Room Info"),
        "_Front32Door": MessageLookupByLibrary.simpleMessage("Front Door"),
        "_Furnished": MessageLookupByLibrary.simpleMessage("Furnished"),
        "_Furnitures": MessageLookupByLibrary.simpleMessage("Furnitures"),
        "_Goodbye": MessageLookupByLibrary.simpleMessage("Goodbye"),
        "_Green": MessageLookupByLibrary.simpleMessage("Green"),
        "_Group": MessageLookupByLibrary.simpleMessage("Group"),
        "_Group9551": MessageLookupByLibrary.simpleMessage("Group_3"),
        "_Group9552": MessageLookupByLibrary.simpleMessage("Group_4"),
        "_Group9553": MessageLookupByLibrary.simpleMessage("Group_5"),
        "_Happy32Feedback": MessageLookupByLibrary.simpleMessage("Happy Feedback"),
        "_INTERNAL95SERVER95ERROR": m2,
        "_INVALID95CONTENT": m3,
        "_INVALID95IDENTIFIER": MessageLookupByLibrary.simpleMessage("Invalid identifier."),
        "_Info": MessageLookupByLibrary.simpleMessage("Info"),
        "_Login": MessageLookupByLibrary.simpleMessage("Login"),
        "_Logout": MessageLookupByLibrary.simpleMessage("Logout"),
        "_MAX95LENGTH95VALIDATION95FAILED": m4,
        "_MISSING95IDENTIFIER95OF95BOUND95OPERATION": MessageLookupByLibrary.simpleMessage("Missing object ID of operation."),
        "_MISSING95REQUIRED95ATTRIBUTE": m5,
        "_MISSING95REQUIRED95PARAMETER": m6,
        "_MISSING95REQUIRED95RELATION": m7,
        "_Material": MessageLookupByLibrary.simpleMessage("Material"),
        "_Message": MessageLookupByLibrary.simpleMessage("Message"),
        "_More32Info": MessageLookupByLibrary.simpleMessage("More Info"),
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
        "_Price": MessageLookupByLibrary.simpleMessage("Price"),
        "_Red": MessageLookupByLibrary.simpleMessage("Red"),
        "_Refresh": MessageLookupByLibrary.simpleMessage("Refresh"),
        "_Remove": MessageLookupByLibrary.simpleMessage("Remove"),
        "_Rooms": MessageLookupByLibrary.simpleMessage("Rooms"),
        "_SCALE95VALIDATION95FAILED": m14,
        "_Sad32Feedback": MessageLookupByLibrary.simpleMessage("Sad Feedback"),
        "_Save": MessageLookupByLibrary.simpleMessage("Save"),
        "_Search": MessageLookupByLibrary.simpleMessage("Search"),
        "_Select": MessageLookupByLibrary.simpleMessage("Select"),
        "_Select32Material": MessageLookupByLibrary.simpleMessage("Select Material"),
        "_Settings": MessageLookupByLibrary.simpleMessage("Settings"),
        "_Sign": MessageLookupByLibrary.simpleMessage("Sign"),
        "_Something32went32wrong4632Please32contact32with32the32system32admins46":
            MessageLookupByLibrary.simpleMessage("Something went wrong. Please contact with the system admins."),
        "_Style": MessageLookupByLibrary.simpleMessage("Style"),
        "_Successful32operation": MessageLookupByLibrary.simpleMessage("Successful operation"),
        "_TOO95FEW95ITEMS": m15,
        "_TOO95FEW95PARAMETERS": m16,
        "_TOO95MANY95ITEMS": m17,
        "_TOO95MANY95PARAMETERS": m18,
        "_TabBar": MessageLookupByLibrary.simpleMessage("TabBar"),
        "_Table": MessageLookupByLibrary.simpleMessage("Table"),
        "_Table324532Colours": MessageLookupByLibrary.simpleMessage("Table - Colours"),
        "_Table324532Doors": MessageLookupByLibrary.simpleMessage("Table - Doors"),
        "_Table324532Rooms": MessageLookupByLibrary.simpleMessage("Table - Rooms"),
        "_Unselect": MessageLookupByLibrary.simpleMessage("Unselect"),
        "_Update32Doors": MessageLookupByLibrary.simpleMessage("Update Doors"),
        "_View": MessageLookupByLibrary.simpleMessage("View"),
        "_Welcome": MessageLookupByLibrary.simpleMessage("Welcome"),
        "_area": MessageLookupByLibrary.simpleMessage("area"),
        "_beginWith": MessageLookupByLibrary.simpleMessage("beginWith"),
        "_blue": MessageLookupByLibrary.simpleMessage("blue"),
        "_built": MessageLookupByLibrary.simpleMessage("built"),
        "_called32successfully": MessageLookupByLibrary.simpleMessage("called successfully"),
        "_contain": MessageLookupByLibrary.simpleMessage("contain"),
        "_cozy": MessageLookupByLibrary.simpleMessage("cozy"),
        "_equal": MessageLookupByLibrary.simpleMessage("equal"),
        "_equals": MessageLookupByLibrary.simpleMessage("equals"),
        "_fabric": MessageLookupByLibrary.simpleMessage("fabric"),
        "_greaterOrEqual": MessageLookupByLibrary.simpleMessage("greaterOrEqual"),
        "_greaterThan": MessageLookupByLibrary.simpleMessage("greaterThan"),
        "_green": MessageLookupByLibrary.simpleMessage("green"),
        "_lessOrEqual": MessageLookupByLibrary.simpleMessage("lessOrEqual"),
        "_lessThan": MessageLookupByLibrary.simpleMessage("lessThan"),
        "_like": MessageLookupByLibrary.simpleMessage("like"),
        "_matches": MessageLookupByLibrary.simpleMessage("matches"),
        "_material": MessageLookupByLibrary.simpleMessage("material"),
        "_name": MessageLookupByLibrary.simpleMessage("name"),
        "_notEqual": MessageLookupByLibrary.simpleMessage("notEqual"),
        "_notEquals": MessageLookupByLibrary.simpleMessage("notEquals"),
        "_plastic": MessageLookupByLibrary.simpleMessage("plastic"),
        "_price": MessageLookupByLibrary.simpleMessage("price"),
        "_red": MessageLookupByLibrary.simpleMessage("red"),
        "_selectMaterial": MessageLookupByLibrary.simpleMessage("selectMaterial"),
        "_sign": MessageLookupByLibrary.simpleMessage("sign"),
        "_uncomfy": MessageLookupByLibrary.simpleMessage("uncomfy"),
        "_wood": MessageLookupByLibrary.simpleMessage("wood")
      };
}
