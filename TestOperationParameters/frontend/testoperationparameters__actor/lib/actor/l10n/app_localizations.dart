//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: 'lib/'+#path(#application.actor.name)+'/l10n/app_localizations.dart'
// Overwrite: true
// Template name: flutter/lib/l10n/app_localizations.dart.hbs
// Application: TestOperationParameters::Actor

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart';
import 'package:test_operation_parameters/actor/l10n/dart/messages_all.dart';

class AppLocalizations {
  AppLocalizations(this.localeName);

  final String localeName;
  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  static const List<Locale> supportedLocales = <Locale>[Locale('en', ''), Locale('hu', '')];

  static Future<AppLocalizations> load(Locale locale) {
    final String name = locale.countryCode.isEmpty ? locale.languageCode : locale.toString();
    final String localeName = Intl.canonicalizedLocale(name);

    return initializeMessages(localeName).then((_) {
      return AppLocalizations(localeName);
    });
  }

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  String lookUpValue(BuildContext context, String value, {List<String> args}) {
    switch (value) {
      case 'ACCESS_DENIED':
        return AppLocalizations.of(context)._ACCESS95DENIED();
      case 'ACCESS_DENIED_FOR_INSTANCE_OF_BOUND_OPERATION':
        return AppLocalizations.of(context)._ACCESS95DENIED95FOR95INSTANCE95OF95BOUND95OPERATION();
      case 'ACCESS_DENIED_INVALID_TYPE':
        return AppLocalizations.of(context)._ACCESS95DENIED95INVALID95TYPE();
      case 'ACCESS_TOKEN_EXPIRED':
        return AppLocalizations.of(context)._ACCESS95TOKEN95EXPIRED();
      case 'API_URL':
        return AppLocalizations.of(context)._API95URL();
      case 'ATTRIBUTES':
        return AppLocalizations.of(context)._ATTRIBUTES();
      case 'AUTHENTICATED_ENTITY_NOT_FOUND':
        return AppLocalizations.of(context)._AUTHENTICATED95ENTITY95NOT95FOUND('');
      case 'AUTHENTICATION_REQUIRED':
        return AppLocalizations.of(context)._AUTHENTICATION95REQUIRED();
      case 'Add':
        return AppLocalizations.of(context)._Add();
      case 'Add Filter':
        return AppLocalizations.of(context)._Add32Filter();
      case 'Address':
        return AppLocalizations.of(context)._Address();
      case 'All Flowers':
        return AppLocalizations.of(context)._All32Flowers();
      case 'All Flowers Label':
        return AppLocalizations.of(context)._All32Flowers32Label();
      case 'Any Gnome':
        return AppLocalizations.of(context)._Any32Gnome();
      case 'Any Gnome Label':
        return AppLocalizations.of(context)._Any32Gnome32Label();
      case 'BOUND_OPERATION_INSTANCE_NOT_FOUND':
        return AppLocalizations.of(context)._BOUND95OPERATION95INSTANCE95NOT95FOUND();
      case 'Back':
        return AppLocalizations.of(context)._Back();
      case 'CANCEL':
        return AppLocalizations.of(context)._CANCEL();
      case 'CONVERSION_FAILED':
        return AppLocalizations.of(context)._CONVERSION95FAILED('', '');
      case 'Calendula':
        return AppLocalizations.of(context)._Calendula();
      case 'Colour':
        return AppLocalizations.of(context)._Colour();
      case 'Create':
        return AppLocalizations.of(context)._Create();
      case 'Create Bouquet':
        return AppLocalizations.of(context)._Create32Bouquet();
      case 'Create Bouquet Plan':
        return AppLocalizations.of(context)._Create32Bouquet32Plan();
      case 'Create Garden':
        return AppLocalizations.of(context)._Create32Garden();
      case 'Daisies':
        return AppLocalizations.of(context)._Daisies();
      case 'Daisies Label':
        return AppLocalizations.of(context)._Daisies32Label();
      case 'Daisy':
        return AppLocalizations.of(context)._Daisy();
      case 'Damaged':
        return AppLocalizations.of(context)._Damaged();
      case 'Dandelion':
        return AppLocalizations.of(context)._Dandelion();
      case 'Decorate Garden':
        return AppLocalizations.of(context)._Decorate32Garden();
      case 'Decoration':
        return AppLocalizations.of(context)._Decoration();
      case 'Decoration Label':
        return AppLocalizations.of(context)._Decoration32Label();
      case 'Delete':
        return AppLocalizations.of(context)._Delete();
      case 'Delicate Flowers':
        return AppLocalizations.of(context)._Delicate32Flowers();
      case 'Delicate Flowers Label':
        return AppLocalizations.of(context)._Delicate32Flowers32Label();
      case 'Delicate flowers':
        return AppLocalizations.of(context)._Delicate32flowers();
      case 'Desired Type':
        return AppLocalizations.of(context)._Desired32Type();
      case 'Edit':
        return AppLocalizations.of(context)._Edit();
      case 'Equipment':
        return AppLocalizations.of(context)._Equipment();
      case 'Equipment Label':
        return AppLocalizations.of(context)._Equipment32Label();
      case 'Extra Gnome':
        return AppLocalizations.of(context)._Extra32Gnome();
      case 'Extra Gnome Label':
        return AppLocalizations.of(context)._Extra32Gnome32Label();
      case 'First Working Equipment':
        return AppLocalizations.of(context)._First32Working32Equipment();
      case 'First Working Equipment Label':
        return AppLocalizations.of(context)._First32Working32Equipment32Label();
      case 'Flowers':
        return AppLocalizations.of(context)._Flowers();
      case 'Flowers Label':
        return AppLocalizations.of(context)._Flowers32Label();
      case 'Form':
        return AppLocalizations.of(context)._Form();
      case 'Form - Create Garden':
        return AppLocalizations.of(context)._Form324532Create32Garden();
      case 'Form - Florist Info':
        return AppLocalizations.of(context)._Form324532Florist32Info();
      case 'Form - Flower':
        return AppLocalizations.of(context)._Form324532Flower();
      case 'Form - Garden Info':
        return AppLocalizations.of(context)._Form324532Garden32Info();
      case 'Form - Gardener Info':
        return AppLocalizations.of(context)._Form324532Gardener32Info();
      case 'Form - Grow Flowers':
        return AppLocalizations.of(context)._Form324532Grow32Flowers();
      case 'Form - Mown The Lawn':
        return AppLocalizations.of(context)._Form324532Mown32The32Lawn();
      case 'Form - Pick Flowers':
        return AppLocalizations.of(context)._Form324532Pick32Flowers();
      case 'Gnome':
        return AppLocalizations.of(context)._Gnome();
      case 'Gnome Label':
        return AppLocalizations.of(context)._Gnome32Label();
      case 'Group':
        return AppLocalizations.of(context)._Group();
      case 'Grow Flowers':
        return AppLocalizations.of(context)._Grow32Flowers();
      case 'Hat Colour':
        return AppLocalizations.of(context)._Hat32Colour();
      case 'INTERNAL_SERVER_ERROR':
        return AppLocalizations.of(context)._INTERNAL95SERVER95ERROR('');
      case 'INVALID_CONTENT':
        return AppLocalizations.of(context)._INVALID95CONTENT('');
      case 'INVALID_IDENTIFIER':
        return AppLocalizations.of(context)._INVALID95IDENTIFIER();
      case 'Id':
        return AppLocalizations.of(context)._Id();
      case 'Id Number':
        return AppLocalizations.of(context)._Id32Number();
      case 'Last Mowing Date':
        return AppLocalizations.of(context)._Last32Mowing32Date();
      case 'Lawn':
        return AppLocalizations.of(context)._Lawn();
      case 'Lawn Label':
        return AppLocalizations.of(context)._Lawn32Label();
      case 'Login':
        return AppLocalizations.of(context)._Login();
      case 'Logout':
        return AppLocalizations.of(context)._Logout();
      case 'MAX_LENGTH_VALIDATION_FAILED':
        return AppLocalizations.of(context)._MAX95LENGTH95VALIDATION95FAILED('', '', '');
      case 'MISSING_IDENTIFIER_OF_BOUND_OPERATION':
        return AppLocalizations.of(context)._MISSING95IDENTIFIER95OF95BOUND95OPERATION();
      case 'MISSING_REQUIRED_ATTRIBUTE':
        return AppLocalizations.of(context)._MISSING95REQUIRED95ATTRIBUTE('');
      case 'MISSING_REQUIRED_PARAMETER':
        return AppLocalizations.of(context)._MISSING95REQUIRED95PARAMETER('');
      case 'MISSING_REQUIRED_RELATION':
        return AppLocalizations.of(context)._MISSING95REQUIRED95RELATION('');
      case 'Menu':
        return AppLocalizations.of(context)._Menu();
      case 'Menu 2':
        return AppLocalizations.of(context)._Menu3250();
      case 'Menu 3':
        return AppLocalizations.of(context)._Menu3251();
      case 'NOT_ACCEPTED_BY_RANGE':
        return AppLocalizations.of(context)._NOT95ACCEPTED95BY95RANGE('', '');
      case 'NULL_ITEM_IS_NOT_SUPPORTED':
        return AppLocalizations.of(context)._NULL95ITEM95IS95NOT95SUPPORTED('');
      case 'NULL_PARAMETER_ITEM_IS_NOT_SUPPORTED':
        return AppLocalizations.of(context)._NULL95PARAMETER95ITEM95IS95NOT95SUPPORTED('');
      case 'Name':
        return AppLocalizations.of(context)._Name();
      case 'Neighbours':
        return AppLocalizations.of(context)._Neighbours();
      case 'Neighbours Label':
        return AppLocalizations.of(context)._Neighbours32Label();
      case 'Next':
        return AppLocalizations.of(context)._Next();
      case 'No results':
        return AppLocalizations.of(context)._No32results();
      case 'Ok':
        return AppLocalizations.of(context)._Ok();
      case 'One Daisy':
        return AppLocalizations.of(context)._One32Daisy();
      case 'One Daisy Label':
        return AppLocalizations.of(context)._One32Daisy32Label();
      case 'Orchid':
        return AppLocalizations.of(context)._Orchid();
      case 'Origin':
        return AppLocalizations.of(context)._Origin();
      case 'Origin Label':
        return AppLocalizations.of(context)._Origin32Label();
      case 'PATTERN_VALIDATION_FAILED':
        return AppLocalizations.of(context)._PATTERN95VALIDATION95FAILED('', '', '');
      case 'PERMISSION_DENIED':
        return AppLocalizations.of(context)._PERMISSION95DENIED('', '');
      case 'PRECISION_VALIDATION_FAILED':
        return AppLocalizations.of(context)._PRECISION95VALIDATION95FAILED('', '', '');
      case 'Pick Some Flowers':
        return AppLocalizations.of(context)._Pick32Some32Flowers();
      case 'Please make sure all fields are filled in correctly.':
        return AppLocalizations.of(context)._Please32make32sure32all32fields32are32filled32in32correctly46();
      case 'Pretty':
        return AppLocalizations.of(context)._Pretty();
      case 'Previous':
        return AppLocalizations.of(context)._Previous();
      case 'Purpose':
        return AppLocalizations.of(context)._Purpose();
      case 'RELATIONS':
        return AppLocalizations.of(context)._RELATIONS();
      case 'Red Flowers':
        return AppLocalizations.of(context)._Red32Flowers();
      case 'Red Flowers Label':
        return AppLocalizations.of(context)._Red32Flowers32Label();
      case 'Red flowers':
        return AppLocalizations.of(context)._Red32flowers();
      case 'Refresh':
        return AppLocalizations.of(context)._Refresh();
      case 'Remove':
        return AppLocalizations.of(context)._Remove();
      case 'Rose':
        return AppLocalizations.of(context)._Rose();
      case 'Roses':
        return AppLocalizations.of(context)._Roses();
      case 'Roses Label':
        return AppLocalizations.of(context)._Roses32Label();
      case 'SCALE_VALIDATION_FAILED':
        return AppLocalizations.of(context)._SCALE95VALIDATION95FAILED('', '', '', '');
      case 'SUBMIT':
        return AppLocalizations.of(context)._SUBMIT();
      case 'Save':
        return AppLocalizations.of(context)._Save();
      case 'Search':
        return AppLocalizations.of(context)._Search();
      case 'Select':
        return AppLocalizations.of(context)._Select();
      case 'Settings':
        return AppLocalizations.of(context)._Settings();
      case 'Single Daisy':
        return AppLocalizations.of(context)._Single32Daisy();
      case 'Something went wrong. Please contact with the system admins.':
        return AppLocalizations.of(context)._Something32went32wrong4632Please32contact32with32the32system32admins46();
      case 'Successful operation':
        return AppLocalizations.of(context)._Successful32operation();
      case 'TOO_FEW_ITEMS':
        return AppLocalizations.of(context)._TOO95FEW95ITEMS('', '');
      case 'TOO_FEW_PARAMETERS':
        return AppLocalizations.of(context)._TOO95FEW95PARAMETERS('', '');
      case 'TOO_MANY_ITEMS':
        return AppLocalizations.of(context)._TOO95MANY95ITEMS('', '');
      case 'TOO_MANY_PARAMETERS':
        return AppLocalizations.of(context)._TOO95MANY95PARAMETERS('', '');
      case 'TabBar':
        return AppLocalizations.of(context)._TabBar();
      case 'Table':
        return AppLocalizations.of(context)._Table();
      case 'Table - Equipment':
        return AppLocalizations.of(context)._Table324532Equipment();
      case 'Table - Extra Gnome':
        return AppLocalizations.of(context)._Table324532Extra32Gnome();
      case 'Table - First Working Equipment':
        return AppLocalizations.of(context)._Table324532First32Working32Equipment();
      case 'Table - Florists':
        return AppLocalizations.of(context)._Table324532Florists();
      case 'Table - Gardeners':
        return AppLocalizations.of(context)._Table324532Gardeners();
      case 'Table - Gardens':
        return AppLocalizations.of(context)._Table324532Gardens();
      case 'Table - Lawn':
        return AppLocalizations.of(context)._Table324532Lawn();
      case 'Table - Neighbours':
        return AppLocalizations.of(context)._Table324532Neighbours();
      case 'Table - One Daisy':
        return AppLocalizations.of(context)._Table324532One32Daisy();
      case 'Table - Origin':
        return AppLocalizations.of(context)._Table324532Origin();
      case 'Table - Red Flowers':
        return AppLocalizations.of(context)._Table324532Red32Flowers();
      case 'Table - Working Equipment':
        return AppLocalizations.of(context)._Table324532Working32Equipment();
      case 'Text Field':
        return AppLocalizations.of(context)._Text32Field();
      case 'Text Field 2':
        return AppLocalizations.of(context)._Text32Field3250();
      case 'Text Field 3':
        return AppLocalizations.of(context)._Text32Field3251();
      case 'Text Field 4':
        return AppLocalizations.of(context)._Text32Field3252();
      case 'Text Field 5':
        return AppLocalizations.of(context)._Text32Field3253();
      case 'Tulip':
        return AppLocalizations.of(context)._Tulip();
      case 'Type':
        return AppLocalizations.of(context)._Type();
      case 'Unselect':
        return AppLocalizations.of(context)._Unselect();
      case 'View':
        return AppLocalizations.of(context)._View();
      case 'View - Create Bouquet':
        return AppLocalizations.of(context)._View324532Create32Bouquet();
      case 'View - Create Bouquet Plan':
        return AppLocalizations.of(context)._View324532Create32Bouquet32Plan();
      case 'View - Decorate Garden':
        return AppLocalizations.of(context)._View324532Decorate32Garden();
      case 'View - Pick Flowers':
        return AppLocalizations.of(context)._View324532Pick32Flowers();
      case 'Welcome Flower':
        return AppLocalizations.of(context)._Welcome32Flower();
      case 'Welcome Flower Label':
        return AppLocalizations.of(context)._Welcome32Flower32Label();
      case 'Welcome flower':
        return AppLocalizations.of(context)._Welcome32flower();
      case 'Working Equipment':
        return AppLocalizations.of(context)._Working32Equipment();
      case 'Working Equipment Label':
        return AppLocalizations.of(context)._Working32Equipment32Label();
      case 'Wrapper Colour':
        return AppLocalizations.of(context)._Wrapper32Colour();
      case 'address':
        return AppLocalizations.of(context)._address();
      case 'beginWith':
        return AppLocalizations.of(context)._beginWith();
      case 'called successfully':
        return AppLocalizations.of(context)._called32successfully();
      case 'cancel':
        return AppLocalizations.of(context)._cancel();
      case 'colour':
        return AppLocalizations.of(context)._colour();
      case 'contain':
        return AppLocalizations.of(context)._contain();
      case 'daisies':
        return AppLocalizations.of(context)._daisies();
      case 'damaged':
        return AppLocalizations.of(context)._damaged();
      case 'date':
        return AppLocalizations.of(context)._date();
      case 'desiredType':
        return AppLocalizations.of(context)._desiredType();
      case 'english':
        return AppLocalizations.of(context)._english();
      case 'equal':
        return AppLocalizations.of(context)._equal();
      case 'equals':
        return AppLocalizations.of(context)._equals();
      case 'football':
        return AppLocalizations.of(context)._football();
      case 'greaterOrEqual':
        return AppLocalizations.of(context)._greaterOrEqual();
      case 'greaterThan':
        return AppLocalizations.of(context)._greaterThan();
      case 'hatColour':
        return AppLocalizations.of(context)._hatColour();
      case 'id':
        return AppLocalizations.of(context)._id();
      case 'idNumber':
        return AppLocalizations.of(context)._idNumber();
      case 'integer':
        return AppLocalizations.of(context)._integer();
      case 'japanese':
        return AppLocalizations.of(context)._japanese();
      case 'lastMowingDate':
        return AppLocalizations.of(context)._lastMowingDate();
      case 'lessOrEqual':
        return AppLocalizations.of(context)._lessOrEqual();
      case 'lessThan':
        return AppLocalizations.of(context)._lessThan();
      case 'like':
        return AppLocalizations.of(context)._like();
      case 'matches':
        return AppLocalizations.of(context)._matches();
      case 'mownTheLawn':
        return AppLocalizations.of(context)._mownTheLawn();
      case 'name':
        return AppLocalizations.of(context)._name();
      case 'notEqual':
        return AppLocalizations.of(context)._notEqual();
      case 'notEquals':
        return AppLocalizations.of(context)._notEquals();
      case 'payground':
        return AppLocalizations.of(context)._payground();
      case 'picnic':
        return AppLocalizations.of(context)._picnic();
      case 'pretty':
        return AppLocalizations.of(context)._pretty();
      case 'purpose':
        return AppLocalizations.of(context)._purpose();
      case 'string':
        return AppLocalizations.of(context)._string();
      case 'submit':
        return AppLocalizations.of(context)._submit();
      case 'textField_4':
        return AppLocalizations.of(context)._textField9552();
      case 'type':
        return AppLocalizations.of(context)._type();
      default:
        return value;
    }
  }

  String _ACCESS95DENIED() {
    return Intl.message(
      'Access denied.',
      name: '_ACCESS95DENIED',
      args: [],
      desc: 'Operation is not exposed to the given actor.',
      locale: localeName,
    );
  }

  String _ACCESS95DENIED95FOR95INSTANCE95OF95BOUND95OPERATION() {
    return Intl.message(
      'Access denied.',
      name: '_ACCESS95DENIED95FOR95INSTANCE95OF95BOUND95OPERATION',
      args: [],
      desc:
          'Instance of bound operation has type that is not exposed to the given actor. (Actor is resolved by access token that will be changed later to be defined by base path of JAX-RS application.)',
      locale: localeName,
    );
  }

  String _ACCESS95DENIED95INVALID95TYPE() {
    return Intl.message(
      'Access denied.',
      name: '_ACCESS95DENIED95INVALID95TYPE',
      args: [],
      desc:
          'Mapped transfer object type of bound operation does not match type of signed identifier. User might call an operation by identifier of different representation (transfer object type) of the requested instance.',
      locale: localeName,
    );
  }

  String _ACCESS95TOKEN95EXPIRED() {
    return Intl.message(
      'Token expired.',
      name: '_ACCESS95TOKEN95EXPIRED',
      args: [],
      desc: 'OAuth 2.0 access token expired, need to refresh it.',
      locale: localeName,
    );
  }

  String _API95URL() {
    return Intl.message(
      'API URL',
      name: '_API95URL',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _ATTRIBUTES() {
    return Intl.message(
      'ATTRIBUTES',
      name: '_ATTRIBUTES',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _AUTHENTICATED95ENTITY95NOT95FOUND(String actor) {
    return Intl.message(
      'User not exists or disabled.',
      name: '_AUTHENTICATED95ENTITY95NOT95FOUND',
      args: [actor],
      desc: 'No user found in da	ase by claims returned in access token. User may deleted/disabled or application has been changed.',
      locale: localeName,
    );
  }

  String _AUTHENTICATION95REQUIRED() {
    return Intl.message(
      'Authentication required.',
      name: '_AUTHENTICATION95REQUIRED',
      args: [],
      desc:
          'OAuth 2.0 access token to call an operation is not sent or incorrect. The same services are exposed to all actors so token data (Client ID) is used to detect the client application so invalid access tokens (missing &quot;Bearer &quot; prefix, invalid content) are ignored (causing this fault).',
      locale: localeName,
    );
  }

  String _Add() {
    return Intl.message(
      'Add',
      name: '_Add',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Add32Filter() {
    return Intl.message(
      'Add Filter',
      name: '_Add32Filter',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Address() {
    return Intl.message(
      'Address',
      name: '_Address',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _All32Flowers() {
    return Intl.message(
      'All Flowers',
      name: '_All32Flowers',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _All32Flowers32Label() {
    return Intl.message(
      'All Flowers Label',
      name: '_All32Flowers32Label',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Any32Gnome() {
    return Intl.message(
      'Any Gnome',
      name: '_Any32Gnome',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Any32Gnome32Label() {
    return Intl.message(
      'Any Gnome Label',
      name: '_Any32Gnome32Label',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _BOUND95OPERATION95INSTANCE95NOT95FOUND() {
    return Intl.message(
      'Not found.',
      name: '_BOUND95OPERATION95INSTANCE95NOT95FOUND',
      args: [],
      desc: 'Instance of bound operation not found in database. It might be deleted.',
      locale: localeName,
    );
  }

  String _Back() {
    return Intl.message(
      'Back',
      name: '_Back',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _CANCEL() {
    return Intl.message(
      'CANCEL',
      name: '_CANCEL',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _CONVERSION95FAILED(String feature, String value) {
    return Intl.message(
      'Conversion failed.',
      name: '_CONVERSION95FAILED',
      args: [feature, value],
      desc: 'Failed to convert attribute value to the expected type. Path expression is returned in location field.',
      locale: localeName,
    );
  }

  String _Calendula() {
    return Intl.message(
      'Calendula',
      name: '_Calendula',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Colour() {
    return Intl.message(
      'Colour',
      name: '_Colour',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Create() {
    return Intl.message(
      'Create',
      name: '_Create',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Create32Bouquet() {
    return Intl.message(
      'Create Bouquet',
      name: '_Create32Bouquet',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Create32Bouquet32Plan() {
    return Intl.message(
      'Create Bouquet Plan',
      name: '_Create32Bouquet32Plan',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Create32Garden() {
    return Intl.message(
      'Create Garden',
      name: '_Create32Garden',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Daisies() {
    return Intl.message(
      'Daisies',
      name: '_Daisies',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Daisies32Label() {
    return Intl.message(
      'Daisies Label',
      name: '_Daisies32Label',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Daisy() {
    return Intl.message(
      'Daisy',
      name: '_Daisy',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Damaged() {
    return Intl.message(
      'Damaged',
      name: '_Damaged',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Dandelion() {
    return Intl.message(
      'Dandelion',
      name: '_Dandelion',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Decorate32Garden() {
    return Intl.message(
      'Decorate Garden',
      name: '_Decorate32Garden',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Decoration() {
    return Intl.message(
      'Decoration',
      name: '_Decoration',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Decoration32Label() {
    return Intl.message(
      'Decoration Label',
      name: '_Decoration32Label',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Delete() {
    return Intl.message(
      'Delete',
      name: '_Delete',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Delicate32Flowers() {
    return Intl.message(
      'Delicate Flowers',
      name: '_Delicate32Flowers',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Delicate32Flowers32Label() {
    return Intl.message(
      'Delicate Flowers Label',
      name: '_Delicate32Flowers32Label',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Delicate32flowers() {
    return Intl.message(
      'Delicate flowers',
      name: '_Delicate32flowers',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Desired32Type() {
    return Intl.message(
      'Desired Type',
      name: '_Desired32Type',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Edit() {
    return Intl.message(
      'Edit',
      name: '_Edit',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Equipment() {
    return Intl.message(
      'Equipment',
      name: '_Equipment',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Equipment32Label() {
    return Intl.message(
      'Equipment Label',
      name: '_Equipment32Label',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Extra32Gnome() {
    return Intl.message(
      'Extra Gnome',
      name: '_Extra32Gnome',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Extra32Gnome32Label() {
    return Intl.message(
      'Extra Gnome Label',
      name: '_Extra32Gnome32Label',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _First32Working32Equipment() {
    return Intl.message(
      'First Working Equipment',
      name: '_First32Working32Equipment',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _First32Working32Equipment32Label() {
    return Intl.message(
      'First Working Equipment Label',
      name: '_First32Working32Equipment32Label',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Flowers() {
    return Intl.message(
      'Flowers',
      name: '_Flowers',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Flowers32Label() {
    return Intl.message(
      'Flowers Label',
      name: '_Flowers32Label',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Form() {
    return Intl.message(
      'Form',
      name: '_Form',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Form324532Create32Garden() {
    return Intl.message(
      'Form - Create Garden',
      name: '_Form324532Create32Garden',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Form324532Florist32Info() {
    return Intl.message(
      'Form - Florist Info',
      name: '_Form324532Florist32Info',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Form324532Flower() {
    return Intl.message(
      'Form - Flower',
      name: '_Form324532Flower',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Form324532Garden32Info() {
    return Intl.message(
      'Form - Garden Info',
      name: '_Form324532Garden32Info',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Form324532Gardener32Info() {
    return Intl.message(
      'Form - Gardener Info',
      name: '_Form324532Gardener32Info',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Form324532Grow32Flowers() {
    return Intl.message(
      'Form - Grow Flowers',
      name: '_Form324532Grow32Flowers',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Form324532Mown32The32Lawn() {
    return Intl.message(
      'Form - Mown The Lawn',
      name: '_Form324532Mown32The32Lawn',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Form324532Pick32Flowers() {
    return Intl.message(
      'Form - Pick Flowers',
      name: '_Form324532Pick32Flowers',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Gnome() {
    return Intl.message(
      'Gnome',
      name: '_Gnome',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Gnome32Label() {
    return Intl.message(
      'Gnome Label',
      name: '_Gnome32Label',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Group() {
    return Intl.message(
      'Group',
      name: '_Group',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Grow32Flowers() {
    return Intl.message(
      'Grow Flowers',
      name: '_Grow32Flowers',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Hat32Colour() {
    return Intl.message(
      'Hat Colour',
      name: '_Hat32Colour',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _INTERNAL95SERVER95ERROR(String exception) {
    return Intl.message(
      'Internal server error.',
      name: '_INTERNAL95SERVER95ERROR',
      args: [exception],
      desc: 'Internal server error that could not fix by user or client, need to analyze by JUDO developers.',
      locale: localeName,
    );
  }

  String _INVALID95CONTENT(String feature) {
    return Intl.message(
      'Invalid content.',
      name: '_INVALID95CONTENT',
      args: [feature],
      desc: 'Content is invalid (collection instead of single value or unknown collection).',
      locale: localeName,
    );
  }

  String _INVALID95IDENTIFIER() {
    return Intl.message(
      'Invalid identifier.',
      name: '_INVALID95IDENTIFIER',
      args: [],
      desc: 'Signed identifier (signature) is invalid.',
      locale: localeName,
    );
  }

  String _Id() {
    return Intl.message(
      'Id',
      name: '_Id',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Id32Number() {
    return Intl.message(
      'Id Number',
      name: '_Id32Number',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Last32Mowing32Date() {
    return Intl.message(
      'Last Mowing Date',
      name: '_Last32Mowing32Date',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Lawn() {
    return Intl.message(
      'Lawn',
      name: '_Lawn',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Lawn32Label() {
    return Intl.message(
      'Lawn Label',
      name: '_Lawn32Label',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Login() {
    return Intl.message(
      'Login',
      name: '_Login',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Logout() {
    return Intl.message(
      'Logout',
      name: '_Logout',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _MAX95LENGTH95VALIDATION95FAILED(String feature, String maxLength, String value) {
    return Intl.message(
      'Value is too long.',
      name: '_MAX95LENGTH95VALIDATION95FAILED',
      args: [feature, maxLength, value],
      desc: 'Length of value is greater than allowed by model.',
      locale: localeName,
    );
  }

  String _MISSING95IDENTIFIER95OF95BOUND95OPERATION() {
    return Intl.message(
      'Missing object ID of operation.',
      name: '_MISSING95IDENTIFIER95OF95BOUND95OPERATION',
      args: [],
      desc: 'Missing signed identifier (HTTP header) of bound operation.',
      locale: localeName,
    );
  }

  String _MISSING95REQUIRED95ATTRIBUTE(String feature) {
    return Intl.message(
      'Missing required attribute.',
      name: '_MISSING95REQUIRED95ATTRIBUTE',
      args: [feature],
      desc: 'A required attribute (path expression is returned in location field) is missing from request.',
      locale: localeName,
    );
  }

  String _MISSING95REQUIRED95PARAMETER(String feature) {
    return Intl.message(
      'Missing required parameter.',
      name: '_MISSING95REQUIRED95PARAMETER',
      args: [feature],
      desc: 'A required single parameter (name is returned in location field) is missing from request.',
      locale: localeName,
    );
  }

  String _MISSING95REQUIRED95RELATION(String feature) {
    return Intl.message(
      'Missing required relation.',
      name: '_MISSING95REQUIRED95RELATION',
      args: [feature],
      desc: 'A required single relation (path expression is returned in location field) is missing from request.',
      locale: localeName,
    );
  }

  String _Menu() {
    return Intl.message(
      'Menu',
      name: '_Menu',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Menu3250() {
    return Intl.message(
      'Menu 2',
      name: '_Menu3250',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Menu3251() {
    return Intl.message(
      'Menu 3',
      name: '_Menu3251',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _NOT95ACCEPTED95BY95RANGE(String identifier, String signedIdentifier) {
    return Intl.message(
      'Invalid reference.',
      name: '_NOT95ACCEPTED95BY95RANGE',
      args: [identifier, signedIdentifier],
      desc: 'Reference is not accepted because of range expression defined for the given relation.',
      locale: localeName,
    );
  }

  String _NULL95ITEM95IS95NOT95SUPPORTED(String feature) {
    return Intl.message(
      'Null item is not supported.',
      name: '_NULL95ITEM95IS95NOT95SUPPORTED',
      args: [feature],
      desc: 'Null item is not accepted as collection relation item.',
      locale: localeName,
    );
  }

  String _NULL95PARAMETER95ITEM95IS95NOT95SUPPORTED(String feature) {
    return Intl.message(
      'Null item is not supported.',
      name: '_NULL95PARAMETER95ITEM95IS95NOT95SUPPORTED',
      args: [feature],
      desc: 'Null item is not accepted as collection parameter item.',
      locale: localeName,
    );
  }

  String _Name() {
    return Intl.message(
      'Name',
      name: '_Name',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Neighbours() {
    return Intl.message(
      'Neighbours',
      name: '_Neighbours',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Neighbours32Label() {
    return Intl.message(
      'Neighbours Label',
      name: '_Neighbours32Label',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Next() {
    return Intl.message(
      'Next',
      name: '_Next',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _No32results() {
    return Intl.message(
      'No results',
      name: '_No32results',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Ok() {
    return Intl.message(
      'Ok',
      name: '_Ok',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _One32Daisy() {
    return Intl.message(
      'One Daisy',
      name: '_One32Daisy',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _One32Daisy32Label() {
    return Intl.message(
      'One Daisy Label',
      name: '_One32Daisy32Label',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Orchid() {
    return Intl.message(
      'Orchid',
      name: '_Orchid',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Origin() {
    return Intl.message(
      'Origin',
      name: '_Origin',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Origin32Label() {
    return Intl.message(
      'Origin Label',
      name: '_Origin32Label',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _PATTERN95VALIDATION95FAILED(String feature, String pattern, String value) {
    return Intl.message(
      'Value does not match pattern.',
      name: '_PATTERN95VALIDATION95FAILED',
      args: [feature, pattern, value],
      desc: 'Value must match a regular expression defined by model.',
      locale: localeName,
    );
  }

  String _PERMISSION95DENIED(String missingPrivileges, String modelElement) {
    return Intl.message(
      'Permission denied.',
      name: '_PERMISSION95DENIED',
      args: [missingPrivileges, modelElement],
      desc: 'Some privileges (CREATE/UPDATE/DELETE) are missing from model element related to the given operation.',
      locale: localeName,
    );
  }

  String _PRECISION95VALIDATION95FAILED(String feature, String precision, String value) {
    return Intl.message(
      'Too many digits.',
      name: '_PRECISION95VALIDATION95FAILED',
      args: [feature, precision, value],
      desc: 'Number of digits of value is greater than defined by model.',
      locale: localeName,
    );
  }

  String _Pick32Some32Flowers() {
    return Intl.message(
      'Pick Some Flowers',
      name: '_Pick32Some32Flowers',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Please32make32sure32all32fields32are32filled32in32correctly46() {
    return Intl.message(
      'Please make sure all fields are filled in correctly.',
      name: '_Please32make32sure32all32fields32are32filled32in32correctly46',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Pretty() {
    return Intl.message(
      'Pretty',
      name: '_Pretty',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Previous() {
    return Intl.message(
      'Previous',
      name: '_Previous',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Purpose() {
    return Intl.message(
      'Purpose',
      name: '_Purpose',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _RELATIONS() {
    return Intl.message(
      'RELATIONS',
      name: '_RELATIONS',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Red32Flowers() {
    return Intl.message(
      'Red Flowers',
      name: '_Red32Flowers',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Red32Flowers32Label() {
    return Intl.message(
      'Red Flowers Label',
      name: '_Red32Flowers32Label',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Red32flowers() {
    return Intl.message(
      'Red flowers',
      name: '_Red32flowers',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Refresh() {
    return Intl.message(
      'Refresh',
      name: '_Refresh',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Remove() {
    return Intl.message(
      'Remove',
      name: '_Remove',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Rose() {
    return Intl.message(
      'Rose',
      name: '_Rose',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Roses() {
    return Intl.message(
      'Roses',
      name: '_Roses',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Roses32Label() {
    return Intl.message(
      'Roses Label',
      name: '_Roses32Label',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _SCALE95VALIDATION95FAILED(String feature, String precision, String scale, String value) {
    return Intl.message(
      'Invalid scale.',
      name: '_SCALE95VALIDATION95FAILED',
      args: [feature, precision, scale, value],
      desc: 'Scale of decimal value is not supported.',
      locale: localeName,
    );
  }

  String _SUBMIT() {
    return Intl.message(
      'SUBMIT',
      name: '_SUBMIT',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Save() {
    return Intl.message(
      'Save',
      name: '_Save',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Search() {
    return Intl.message(
      'Search',
      name: '_Search',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Select() {
    return Intl.message(
      'Select',
      name: '_Select',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Settings() {
    return Intl.message(
      'Settings',
      name: '_Settings',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Single32Daisy() {
    return Intl.message(
      'Single Daisy',
      name: '_Single32Daisy',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Something32went32wrong4632Please32contact32with32the32system32admins46() {
    return Intl.message(
      'Something went wrong. Please contact with the system admins.',
      name: '_Something32went32wrong4632Please32contact32with32the32system32admins46',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Successful32operation() {
    return Intl.message(
      'Successful operation',
      name: '_Successful32operation',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _TOO95FEW95ITEMS(String feature, String size) {
    return Intl.message(
      'Too few items in relation.',
      name: '_TOO95FEW95ITEMS',
      args: [feature, size],
      desc: 'Relation (path expression is returned in location field) needs a collection, request contains too few items.',
      locale: localeName,
    );
  }

  String _TOO95FEW95PARAMETERS(String feature, String size) {
    return Intl.message(
      'Too few items in parameter.',
      name: '_TOO95FEW95PARAMETERS',
      args: [feature, size],
      desc: 'Parameter (name is returned in location field) needs a collection, request contains too few items.',
      locale: localeName,
    );
  }

  String _TOO95MANY95ITEMS(String feature, String size) {
    return Intl.message(
      'Too many items in relation.',
      name: '_TOO95MANY95ITEMS',
      args: [feature, size],
      desc: 'Relation (path expression is returned in location field) needs a collection, request container too many items.',
      locale: localeName,
    );
  }

  String _TOO95MANY95PARAMETERS(String feature, String size) {
    return Intl.message(
      'Too many items in parameter.',
      name: '_TOO95MANY95PARAMETERS',
      args: [feature, size],
      desc: 'Parameter (name is returned in location field) needs a collection, request container too many items.',
      locale: localeName,
    );
  }

  String _TabBar() {
    return Intl.message(
      'TabBar',
      name: '_TabBar',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Table() {
    return Intl.message(
      'Table',
      name: '_Table',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Table324532Equipment() {
    return Intl.message(
      'Table - Equipment',
      name: '_Table324532Equipment',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Table324532Extra32Gnome() {
    return Intl.message(
      'Table - Extra Gnome',
      name: '_Table324532Extra32Gnome',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Table324532First32Working32Equipment() {
    return Intl.message(
      'Table - First Working Equipment',
      name: '_Table324532First32Working32Equipment',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Table324532Florists() {
    return Intl.message(
      'Table - Florists',
      name: '_Table324532Florists',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Table324532Gardeners() {
    return Intl.message(
      'Table - Gardeners',
      name: '_Table324532Gardeners',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Table324532Gardens() {
    return Intl.message(
      'Table - Gardens',
      name: '_Table324532Gardens',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Table324532Lawn() {
    return Intl.message(
      'Table - Lawn',
      name: '_Table324532Lawn',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Table324532Neighbours() {
    return Intl.message(
      'Table - Neighbours',
      name: '_Table324532Neighbours',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Table324532One32Daisy() {
    return Intl.message(
      'Table - One Daisy',
      name: '_Table324532One32Daisy',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Table324532Origin() {
    return Intl.message(
      'Table - Origin',
      name: '_Table324532Origin',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Table324532Red32Flowers() {
    return Intl.message(
      'Table - Red Flowers',
      name: '_Table324532Red32Flowers',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Table324532Working32Equipment() {
    return Intl.message(
      'Table - Working Equipment',
      name: '_Table324532Working32Equipment',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Text32Field() {
    return Intl.message(
      'Text Field',
      name: '_Text32Field',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Text32Field3250() {
    return Intl.message(
      'Text Field 2',
      name: '_Text32Field3250',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Text32Field3251() {
    return Intl.message(
      'Text Field 3',
      name: '_Text32Field3251',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Text32Field3252() {
    return Intl.message(
      'Text Field 4',
      name: '_Text32Field3252',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Text32Field3253() {
    return Intl.message(
      'Text Field 5',
      name: '_Text32Field3253',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Tulip() {
    return Intl.message(
      'Tulip',
      name: '_Tulip',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Type() {
    return Intl.message(
      'Type',
      name: '_Type',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Unselect() {
    return Intl.message(
      'Unselect',
      name: '_Unselect',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _View() {
    return Intl.message(
      'View',
      name: '_View',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _View324532Create32Bouquet() {
    return Intl.message(
      'View - Create Bouquet',
      name: '_View324532Create32Bouquet',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _View324532Create32Bouquet32Plan() {
    return Intl.message(
      'View - Create Bouquet Plan',
      name: '_View324532Create32Bouquet32Plan',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _View324532Decorate32Garden() {
    return Intl.message(
      'View - Decorate Garden',
      name: '_View324532Decorate32Garden',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _View324532Pick32Flowers() {
    return Intl.message(
      'View - Pick Flowers',
      name: '_View324532Pick32Flowers',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Welcome32Flower() {
    return Intl.message(
      'Welcome Flower',
      name: '_Welcome32Flower',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Welcome32Flower32Label() {
    return Intl.message(
      'Welcome Flower Label',
      name: '_Welcome32Flower32Label',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Welcome32flower() {
    return Intl.message(
      'Welcome flower',
      name: '_Welcome32flower',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Working32Equipment() {
    return Intl.message(
      'Working Equipment',
      name: '_Working32Equipment',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Working32Equipment32Label() {
    return Intl.message(
      'Working Equipment Label',
      name: '_Working32Equipment32Label',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Wrapper32Colour() {
    return Intl.message(
      'Wrapper Colour',
      name: '_Wrapper32Colour',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _address() {
    return Intl.message(
      'address',
      name: '_address',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _beginWith() {
    return Intl.message(
      'beginWith',
      name: '_beginWith',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _called32successfully() {
    return Intl.message(
      'called successfully',
      name: '_called32successfully',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _cancel() {
    return Intl.message(
      'cancel',
      name: '_cancel',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _colour() {
    return Intl.message(
      'colour',
      name: '_colour',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _contain() {
    return Intl.message(
      'contain',
      name: '_contain',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _daisies() {
    return Intl.message(
      'daisies',
      name: '_daisies',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _damaged() {
    return Intl.message(
      'damaged',
      name: '_damaged',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _date() {
    return Intl.message(
      'date',
      name: '_date',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _desiredType() {
    return Intl.message(
      'desiredType',
      name: '_desiredType',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _english() {
    return Intl.message(
      'english',
      name: '_english',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _equal() {
    return Intl.message(
      'equal',
      name: '_equal',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _equals() {
    return Intl.message(
      'equals',
      name: '_equals',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _football() {
    return Intl.message(
      'football',
      name: '_football',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _greaterOrEqual() {
    return Intl.message(
      'greaterOrEqual',
      name: '_greaterOrEqual',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _greaterThan() {
    return Intl.message(
      'greaterThan',
      name: '_greaterThan',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _hatColour() {
    return Intl.message(
      'hatColour',
      name: '_hatColour',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _id() {
    return Intl.message(
      'id',
      name: '_id',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _idNumber() {
    return Intl.message(
      'idNumber',
      name: '_idNumber',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _integer() {
    return Intl.message(
      'integer',
      name: '_integer',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _japanese() {
    return Intl.message(
      'japanese',
      name: '_japanese',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _lastMowingDate() {
    return Intl.message(
      'lastMowingDate',
      name: '_lastMowingDate',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _lessOrEqual() {
    return Intl.message(
      'lessOrEqual',
      name: '_lessOrEqual',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _lessThan() {
    return Intl.message(
      'lessThan',
      name: '_lessThan',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _like() {
    return Intl.message(
      'like',
      name: '_like',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _matches() {
    return Intl.message(
      'matches',
      name: '_matches',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _mownTheLawn() {
    return Intl.message(
      'mownTheLawn',
      name: '_mownTheLawn',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _name() {
    return Intl.message(
      'name',
      name: '_name',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _notEqual() {
    return Intl.message(
      'notEqual',
      name: '_notEqual',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _notEquals() {
    return Intl.message(
      'notEquals',
      name: '_notEquals',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _payground() {
    return Intl.message(
      'payground',
      name: '_payground',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _picnic() {
    return Intl.message(
      'picnic',
      name: '_picnic',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _pretty() {
    return Intl.message(
      'pretty',
      name: '_pretty',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _purpose() {
    return Intl.message(
      'purpose',
      name: '_purpose',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _string() {
    return Intl.message(
      'string',
      name: '_string',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _submit() {
    return Intl.message(
      'submit',
      name: '_submit',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _textField9552() {
    return Intl.message(
      'textField_4',
      name: '_textField9552',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _type() {
    return Intl.message(
      'type',
      name: '_type',
      args: [],
      desc: '',
      locale: localeName,
    );
  }
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'hu'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) => AppLocalizations.load(locale);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
