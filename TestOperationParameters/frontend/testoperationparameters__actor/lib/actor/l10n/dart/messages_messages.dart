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
        "_ATTRIBUTES": MessageLookupByLibrary.simpleMessage("ATTRIBUTES"),
        "_AUTHENTICATED95ENTITY95NOT95FOUND": m0,
        "_AUTHENTICATION95REQUIRED": MessageLookupByLibrary.simpleMessage("Authentication required."),
        "_Add": MessageLookupByLibrary.simpleMessage("Add"),
        "_Add32Filter": MessageLookupByLibrary.simpleMessage("Add Filter"),
        "_Address": MessageLookupByLibrary.simpleMessage("Address"),
        "_All32Flowers": MessageLookupByLibrary.simpleMessage("All Flowers"),
        "_All32Flowers32Label": MessageLookupByLibrary.simpleMessage("All Flowers Label"),
        "_Any32Gnome": MessageLookupByLibrary.simpleMessage("Any Gnome"),
        "_Any32Gnome32Label": MessageLookupByLibrary.simpleMessage("Any Gnome Label"),
        "_BOUND95OPERATION95INSTANCE95NOT95FOUND": MessageLookupByLibrary.simpleMessage("Not found."),
        "_Back": MessageLookupByLibrary.simpleMessage("Back"),
        "_CANCEL": MessageLookupByLibrary.simpleMessage("CANCEL"),
        "_CONVERSION95FAILED": m1,
        "_Calendula": MessageLookupByLibrary.simpleMessage("Calendula"),
        "_Colour": MessageLookupByLibrary.simpleMessage("Colour"),
        "_Create": MessageLookupByLibrary.simpleMessage("Create"),
        "_Create32Bouquet": MessageLookupByLibrary.simpleMessage("Create Bouquet"),
        "_Create32Bouquet32Plan": MessageLookupByLibrary.simpleMessage("Create Bouquet Plan"),
        "_Create32Garden": MessageLookupByLibrary.simpleMessage("Create Garden"),
        "_Daisies": MessageLookupByLibrary.simpleMessage("Daisies"),
        "_Daisies32Label": MessageLookupByLibrary.simpleMessage("Daisies Label"),
        "_Daisy": MessageLookupByLibrary.simpleMessage("Daisy"),
        "_Damaged": MessageLookupByLibrary.simpleMessage("Damaged"),
        "_Dandelion": MessageLookupByLibrary.simpleMessage("Dandelion"),
        "_Decorate32Garden": MessageLookupByLibrary.simpleMessage("Decorate Garden"),
        "_Decoration": MessageLookupByLibrary.simpleMessage("Decoration"),
        "_Decoration32Label": MessageLookupByLibrary.simpleMessage("Decoration Label"),
        "_Delete": MessageLookupByLibrary.simpleMessage("Delete"),
        "_Delicate32Flowers": MessageLookupByLibrary.simpleMessage("Delicate Flowers"),
        "_Delicate32Flowers32Label": MessageLookupByLibrary.simpleMessage("Delicate Flowers Label"),
        "_Delicate32flowers": MessageLookupByLibrary.simpleMessage("Delicate flowers"),
        "_Desired32Type": MessageLookupByLibrary.simpleMessage("Desired Type"),
        "_Edit": MessageLookupByLibrary.simpleMessage("Edit"),
        "_Equipment": MessageLookupByLibrary.simpleMessage("Equipment"),
        "_Equipment32Label": MessageLookupByLibrary.simpleMessage("Equipment Label"),
        "_Extra32Gnome": MessageLookupByLibrary.simpleMessage("Extra Gnome"),
        "_Extra32Gnome32Label": MessageLookupByLibrary.simpleMessage("Extra Gnome Label"),
        "_First32Working32Equipment": MessageLookupByLibrary.simpleMessage("First Working Equipment"),
        "_First32Working32Equipment32Label": MessageLookupByLibrary.simpleMessage("First Working Equipment Label"),
        "_Flowers": MessageLookupByLibrary.simpleMessage("Flowers"),
        "_Flowers32Label": MessageLookupByLibrary.simpleMessage("Flowers Label"),
        "_Form": MessageLookupByLibrary.simpleMessage("Form"),
        "_Form324532Create32Garden": MessageLookupByLibrary.simpleMessage("Form - Create Garden"),
        "_Form324532Florist32Info": MessageLookupByLibrary.simpleMessage("Form - Florist Info"),
        "_Form324532Flower": MessageLookupByLibrary.simpleMessage("Form - Flower"),
        "_Form324532Garden32Info": MessageLookupByLibrary.simpleMessage("Form - Garden Info"),
        "_Form324532Gardener32Info": MessageLookupByLibrary.simpleMessage("Form - Gardener Info"),
        "_Form324532Grow32Flowers": MessageLookupByLibrary.simpleMessage("Form - Grow Flowers"),
        "_Form324532Mown32The32Lawn": MessageLookupByLibrary.simpleMessage("Form - Mown The Lawn"),
        "_Form324532Pick32Flowers": MessageLookupByLibrary.simpleMessage("Form - Pick Flowers"),
        "_Gnome": MessageLookupByLibrary.simpleMessage("Gnome"),
        "_Gnome32Label": MessageLookupByLibrary.simpleMessage("Gnome Label"),
        "_Group": MessageLookupByLibrary.simpleMessage("Group"),
        "_Grow32Flowers": MessageLookupByLibrary.simpleMessage("Grow Flowers"),
        "_Hat32Colour": MessageLookupByLibrary.simpleMessage("Hat Colour"),
        "_INTERNAL95SERVER95ERROR": m2,
        "_INVALID95CONTENT": m3,
        "_INVALID95IDENTIFIER": MessageLookupByLibrary.simpleMessage("Invalid identifier."),
        "_Id": MessageLookupByLibrary.simpleMessage("Id"),
        "_Id32Number": MessageLookupByLibrary.simpleMessage("Id Number"),
        "_Last32Mowing32Date": MessageLookupByLibrary.simpleMessage("Last Mowing Date"),
        "_Lawn": MessageLookupByLibrary.simpleMessage("Lawn"),
        "_Lawn32Label": MessageLookupByLibrary.simpleMessage("Lawn Label"),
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
        "_NOT95ACCEPTED95BY95RANGE": m8,
        "_NULL95ITEM95IS95NOT95SUPPORTED": m9,
        "_NULL95PARAMETER95ITEM95IS95NOT95SUPPORTED": m10,
        "_Name": MessageLookupByLibrary.simpleMessage("Name"),
        "_Neighbours": MessageLookupByLibrary.simpleMessage("Neighbours"),
        "_Neighbours32Label": MessageLookupByLibrary.simpleMessage("Neighbours Label"),
        "_Next": MessageLookupByLibrary.simpleMessage("Next"),
        "_No32results": MessageLookupByLibrary.simpleMessage("No results"),
        "_Ok": MessageLookupByLibrary.simpleMessage("Ok"),
        "_One32Daisy": MessageLookupByLibrary.simpleMessage("One Daisy"),
        "_One32Daisy32Label": MessageLookupByLibrary.simpleMessage("One Daisy Label"),
        "_Orchid": MessageLookupByLibrary.simpleMessage("Orchid"),
        "_Origin": MessageLookupByLibrary.simpleMessage("Origin"),
        "_Origin32Label": MessageLookupByLibrary.simpleMessage("Origin Label"),
        "_PATTERN95VALIDATION95FAILED": m11,
        "_PERMISSION95DENIED": m12,
        "_PRECISION95VALIDATION95FAILED": m13,
        "_Pick32Some32Flowers": MessageLookupByLibrary.simpleMessage("Pick Some Flowers"),
        "_Please32make32sure32all32fields32are32filled32in32correctly46":
            MessageLookupByLibrary.simpleMessage("Please make sure all fields are filled in correctly."),
        "_Pretty": MessageLookupByLibrary.simpleMessage("Pretty"),
        "_Previous": MessageLookupByLibrary.simpleMessage("Previous"),
        "_Purpose": MessageLookupByLibrary.simpleMessage("Purpose"),
        "_RELATIONS": MessageLookupByLibrary.simpleMessage("RELATIONS"),
        "_Red32Flowers": MessageLookupByLibrary.simpleMessage("Red Flowers"),
        "_Red32Flowers32Label": MessageLookupByLibrary.simpleMessage("Red Flowers Label"),
        "_Red32flowers": MessageLookupByLibrary.simpleMessage("Red flowers"),
        "_Refresh": MessageLookupByLibrary.simpleMessage("Refresh"),
        "_Remove": MessageLookupByLibrary.simpleMessage("Remove"),
        "_Rose": MessageLookupByLibrary.simpleMessage("Rose"),
        "_Roses": MessageLookupByLibrary.simpleMessage("Roses"),
        "_Roses32Label": MessageLookupByLibrary.simpleMessage("Roses Label"),
        "_SCALE95VALIDATION95FAILED": m14,
        "_SUBMIT": MessageLookupByLibrary.simpleMessage("SUBMIT"),
        "_Save": MessageLookupByLibrary.simpleMessage("Save"),
        "_Search": MessageLookupByLibrary.simpleMessage("Search"),
        "_Select": MessageLookupByLibrary.simpleMessage("Select"),
        "_Settings": MessageLookupByLibrary.simpleMessage("Settings"),
        "_Single32Daisy": MessageLookupByLibrary.simpleMessage("Single Daisy"),
        "_Something32went32wrong4632Please32contact32with32the32system32admins46":
            MessageLookupByLibrary.simpleMessage("Something went wrong. Please contact with the system admins."),
        "_Successful32operation": MessageLookupByLibrary.simpleMessage("Successful operation"),
        "_TOO95FEW95ITEMS": m15,
        "_TOO95FEW95PARAMETERS": m16,
        "_TOO95MANY95ITEMS": m17,
        "_TOO95MANY95PARAMETERS": m18,
        "_TabBar": MessageLookupByLibrary.simpleMessage("TabBar"),
        "_Table": MessageLookupByLibrary.simpleMessage("Table"),
        "_Table324532Equipment": MessageLookupByLibrary.simpleMessage("Table - Equipment"),
        "_Table324532Extra32Gnome": MessageLookupByLibrary.simpleMessage("Table - Extra Gnome"),
        "_Table324532First32Working32Equipment": MessageLookupByLibrary.simpleMessage("Table - First Working Equipment"),
        "_Table324532Florists": MessageLookupByLibrary.simpleMessage("Table - Florists"),
        "_Table324532Gardeners": MessageLookupByLibrary.simpleMessage("Table - Gardeners"),
        "_Table324532Gardens": MessageLookupByLibrary.simpleMessage("Table - Gardens"),
        "_Table324532Lawn": MessageLookupByLibrary.simpleMessage("Table - Lawn"),
        "_Table324532Neighbours": MessageLookupByLibrary.simpleMessage("Table - Neighbours"),
        "_Table324532One32Daisy": MessageLookupByLibrary.simpleMessage("Table - One Daisy"),
        "_Table324532Origin": MessageLookupByLibrary.simpleMessage("Table - Origin"),
        "_Table324532Red32Flowers": MessageLookupByLibrary.simpleMessage("Table - Red Flowers"),
        "_Table324532Working32Equipment": MessageLookupByLibrary.simpleMessage("Table - Working Equipment"),
        "_Text32Field": MessageLookupByLibrary.simpleMessage("Text Field"),
        "_Text32Field3250": MessageLookupByLibrary.simpleMessage("Text Field 2"),
        "_Text32Field3251": MessageLookupByLibrary.simpleMessage("Text Field 3"),
        "_Text32Field3252": MessageLookupByLibrary.simpleMessage("Text Field 4"),
        "_Text32Field3253": MessageLookupByLibrary.simpleMessage("Text Field 5"),
        "_Tulip": MessageLookupByLibrary.simpleMessage("Tulip"),
        "_Type": MessageLookupByLibrary.simpleMessage("Type"),
        "_Unselect": MessageLookupByLibrary.simpleMessage("Unselect"),
        "_View": MessageLookupByLibrary.simpleMessage("View"),
        "_View324532Create32Bouquet": MessageLookupByLibrary.simpleMessage("View - Create Bouquet"),
        "_View324532Create32Bouquet32Plan": MessageLookupByLibrary.simpleMessage("View - Create Bouquet Plan"),
        "_View324532Decorate32Garden": MessageLookupByLibrary.simpleMessage("View - Decorate Garden"),
        "_View324532Pick32Flowers": MessageLookupByLibrary.simpleMessage("View - Pick Flowers"),
        "_Welcome32Flower": MessageLookupByLibrary.simpleMessage("Welcome Flower"),
        "_Welcome32Flower32Label": MessageLookupByLibrary.simpleMessage("Welcome Flower Label"),
        "_Welcome32flower": MessageLookupByLibrary.simpleMessage("Welcome flower"),
        "_Working32Equipment": MessageLookupByLibrary.simpleMessage("Working Equipment"),
        "_Working32Equipment32Label": MessageLookupByLibrary.simpleMessage("Working Equipment Label"),
        "_Wrapper32Colour": MessageLookupByLibrary.simpleMessage("Wrapper Colour"),
        "_address": MessageLookupByLibrary.simpleMessage("address"),
        "_beginWith": MessageLookupByLibrary.simpleMessage("beginWith"),
        "_called32successfully": MessageLookupByLibrary.simpleMessage("called successfully"),
        "_cancel": MessageLookupByLibrary.simpleMessage("cancel"),
        "_colour": MessageLookupByLibrary.simpleMessage("colour"),
        "_contain": MessageLookupByLibrary.simpleMessage("contain"),
        "_daisies": MessageLookupByLibrary.simpleMessage("daisies"),
        "_damaged": MessageLookupByLibrary.simpleMessage("damaged"),
        "_date": MessageLookupByLibrary.simpleMessage("date"),
        "_desiredType": MessageLookupByLibrary.simpleMessage("desiredType"),
        "_english": MessageLookupByLibrary.simpleMessage("english"),
        "_equal": MessageLookupByLibrary.simpleMessage("equal"),
        "_equals": MessageLookupByLibrary.simpleMessage("equals"),
        "_football": MessageLookupByLibrary.simpleMessage("football"),
        "_greaterOrEqual": MessageLookupByLibrary.simpleMessage("greaterOrEqual"),
        "_greaterThan": MessageLookupByLibrary.simpleMessage("greaterThan"),
        "_hatColour": MessageLookupByLibrary.simpleMessage("hatColour"),
        "_id": MessageLookupByLibrary.simpleMessage("id"),
        "_idNumber": MessageLookupByLibrary.simpleMessage("idNumber"),
        "_integer": MessageLookupByLibrary.simpleMessage("integer"),
        "_japanese": MessageLookupByLibrary.simpleMessage("japanese"),
        "_lastMowingDate": MessageLookupByLibrary.simpleMessage("lastMowingDate"),
        "_lessOrEqual": MessageLookupByLibrary.simpleMessage("lessOrEqual"),
        "_lessThan": MessageLookupByLibrary.simpleMessage("lessThan"),
        "_like": MessageLookupByLibrary.simpleMessage("like"),
        "_matches": MessageLookupByLibrary.simpleMessage("matches"),
        "_mownTheLawn": MessageLookupByLibrary.simpleMessage("mownTheLawn"),
        "_name": MessageLookupByLibrary.simpleMessage("name"),
        "_notEqual": MessageLookupByLibrary.simpleMessage("notEqual"),
        "_notEquals": MessageLookupByLibrary.simpleMessage("notEquals"),
        "_payground": MessageLookupByLibrary.simpleMessage("payground"),
        "_picnic": MessageLookupByLibrary.simpleMessage("picnic"),
        "_pretty": MessageLookupByLibrary.simpleMessage("pretty"),
        "_purpose": MessageLookupByLibrary.simpleMessage("purpose"),
        "_string": MessageLookupByLibrary.simpleMessage("string"),
        "_submit": MessageLookupByLibrary.simpleMessage("submit"),
        "_textField9552": MessageLookupByLibrary.simpleMessage("textField_4"),
        "_type": MessageLookupByLibrary.simpleMessage("type")
      };
}
