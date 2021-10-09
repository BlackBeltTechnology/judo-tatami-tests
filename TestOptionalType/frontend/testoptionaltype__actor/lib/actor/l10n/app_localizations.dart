//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: 'lib/'+#path(#application.actor.name)+'/l10n/app_localizations.dart'
// Overwrite: true
// Template name: flutter/lib/l10n/app_localizations.dart.hbs
// Application: TestOptionalType::Actor

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart';
import 'package:test_optional_type/actor/l10n/dart/messages_all.dart';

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
      case 'AUTHENTICATED_ENTITY_NOT_FOUND':
        return AppLocalizations.of(context)._AUTHENTICATED95ENTITY95NOT95FOUND('');
      case 'AUTHENTICATION_REQUIRED':
        return AppLocalizations.of(context)._AUTHENTICATION95REQUIRED();
      case 'Account Entities':
        return AppLocalizations.of(context)._Account32Entities();
      case 'Add':
        return AppLocalizations.of(context)._Add();
      case 'Add Filter':
        return AppLocalizations.of(context)._Add32Filter();
      case 'Address':
        return AppLocalizations.of(context)._Address();
      case 'BOUND_OPERATION_INSTANCE_NOT_FOUND':
        return AppLocalizations.of(context)._BOUND95OPERATION95INSTANCE95NOT95FOUND();
      case 'Back':
        return AppLocalizations.of(context)._Back();
      case 'Balance':
        return AppLocalizations.of(context)._Balance();
      case 'Bank':
        return AppLocalizations.of(context)._Bank();
      case 'Bank Accounts':
        return AppLocalizations.of(context)._Bank32Accounts();
      case 'Bank Entities':
        return AppLocalizations.of(context)._Bank32Entities();
      case 'Bank Name':
        return AppLocalizations.of(context)._Bank32Name();
      case 'Banks':
        return AppLocalizations.of(context)._Banks();
      case 'CONVERSION_FAILED':
        return AppLocalizations.of(context)._CONVERSION95FAILED('', '');
      case 'Companies':
        return AppLocalizations.of(context)._Companies();
      case 'Company Entities':
        return AppLocalizations.of(context)._Company32Entities();
      case 'Create':
        return AppLocalizations.of(context)._Create();
      case 'Credit':
        return AppLocalizations.of(context)._Credit();
      case 'Delete':
        return AppLocalizations.of(context)._Delete();
      case 'Deposit':
        return AppLocalizations.of(context)._Deposit();
      case 'Edit':
        return AppLocalizations.of(context)._Edit();
      case 'Form':
        return AppLocalizations.of(context)._Form();
      case 'Form - Bank':
        return AppLocalizations.of(context)._Form324532Bank();
      case 'Form - Bank Account':
        return AppLocalizations.of(context)._Form324532Bank32Account();
      case 'Form - Bank Account Info':
        return AppLocalizations.of(context)._Form324532Bank32Account32Info();
      case 'Form - Bank Info':
        return AppLocalizations.of(context)._Form324532Bank32Info();
      case 'Form - Company':
        return AppLocalizations.of(context)._Form324532Company();
      case 'Form - Company Info':
        return AppLocalizations.of(context)._Form324532Company32Info();
      case 'INTERNAL_SERVER_ERROR':
        return AppLocalizations.of(context)._INTERNAL95SERVER95ERROR('');
      case 'INVALID_CONTENT':
        return AppLocalizations.of(context)._INVALID95CONTENT('');
      case 'INVALID_IDENTIFIER':
        return AppLocalizations.of(context)._INVALID95IDENTIFIER();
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
      case 'Main Account':
        return AppLocalizations.of(context)._Main32Account();
      case 'Main Bank Account':
        return AppLocalizations.of(context)._Main32Bank32Account();
      case 'NOT_ACCEPTED_BY_RANGE':
        return AppLocalizations.of(context)._NOT95ACCEPTED95BY95RANGE('', '');
      case 'NULL_ITEM_IS_NOT_SUPPORTED':
        return AppLocalizations.of(context)._NULL95ITEM95IS95NOT95SUPPORTED('');
      case 'NULL_PARAMETER_ITEM_IS_NOT_SUPPORTED':
        return AppLocalizations.of(context)._NULL95PARAMETER95ITEM95IS95NOT95SUPPORTED('');
      case 'Name':
        return AppLocalizations.of(context)._Name();
      case 'Name And Address':
        return AppLocalizations.of(context)._Name32And32Address();
      case 'Name And Reg Number':
        return AppLocalizations.of(context)._Name32And32Reg32Number();
      case 'Next':
        return AppLocalizations.of(context)._Next();
      case 'No results':
        return AppLocalizations.of(context)._No32results();
      case 'Number':
        return AppLocalizations.of(context)._Number();
      case 'PATTERN_VALIDATION_FAILED':
        return AppLocalizations.of(context)._PATTERN95VALIDATION95FAILED('', '', '');
      case 'PERMISSION_DENIED':
        return AppLocalizations.of(context)._PERMISSION95DENIED('', '');
      case 'PRECISION_VALIDATION_FAILED':
        return AppLocalizations.of(context)._PRECISION95VALIDATION95FAILED('', '', '');
      case 'Please make sure all fields are filled in correctly.':
        return AppLocalizations.of(context)._Please32make32sure32all32fields32are32filled32in32correctly46();
      case 'Previous':
        return AppLocalizations.of(context)._Previous();
      case 'Refresh':
        return AppLocalizations.of(context)._Refresh();
      case 'Reg Number':
        return AppLocalizations.of(context)._Reg32Number();
      case 'Remove':
        return AppLocalizations.of(context)._Remove();
      case 'SCALE_VALIDATION_FAILED':
        return AppLocalizations.of(context)._SCALE95VALIDATION95FAILED('', '', '', '');
      case 'Save':
        return AppLocalizations.of(context)._Save();
      case 'Search':
        return AppLocalizations.of(context)._Search();
      case 'Select':
        return AppLocalizations.of(context)._Select();
      case 'Settings':
        return AppLocalizations.of(context)._Settings();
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
      case 'Table':
        return AppLocalizations.of(context)._Table();
      case 'Table - Bank':
        return AppLocalizations.of(context)._Table324532Bank();
      case 'Table - Bank Accounts':
        return AppLocalizations.of(context)._Table324532Bank32Accounts();
      case 'Table - Banks':
        return AppLocalizations.of(context)._Table324532Banks();
      case 'Table - Companies':
        return AppLocalizations.of(context)._Table324532Companies();
      case 'Table - E Accounts':
        return AppLocalizations.of(context)._Table324532E32Accounts();
      case 'Table - E Banks':
        return AppLocalizations.of(context)._Table324532E32Banks();
      case 'Table - E Companies':
        return AppLocalizations.of(context)._Table324532E32Companies();
      case 'Table - Main Bank Account':
        return AppLocalizations.of(context)._Table324532Main32Bank32Account();
      case 'Unselect':
        return AppLocalizations.of(context)._Unselect();
      case 'View':
        return AppLocalizations.of(context)._View();
      case 'Withdrawal':
        return AppLocalizations.of(context)._Withdrawal();
      case 'address':
        return AppLocalizations.of(context)._address();
      case 'balance':
        return AppLocalizations.of(context)._balance();
      case 'bankName':
        return AppLocalizations.of(context)._bankName();
      case 'beginWith':
        return AppLocalizations.of(context)._beginWith();
      case 'called successfully':
        return AppLocalizations.of(context)._called32successfully();
      case 'contain':
        return AppLocalizations.of(context)._contain();
      case 'credit':
        return AppLocalizations.of(context)._credit();
      case 'deposit':
        return AppLocalizations.of(context)._deposit();
      case 'equal':
        return AppLocalizations.of(context)._equal();
      case 'equals':
        return AppLocalizations.of(context)._equals();
      case 'greaterOrEqual':
        return AppLocalizations.of(context)._greaterOrEqual();
      case 'greaterThan':
        return AppLocalizations.of(context)._greaterThan();
      case 'lessOrEqual':
        return AppLocalizations.of(context)._lessOrEqual();
      case 'lessThan':
        return AppLocalizations.of(context)._lessThan();
      case 'like':
        return AppLocalizations.of(context)._like();
      case 'matches':
        return AppLocalizations.of(context)._matches();
      case 'name':
        return AppLocalizations.of(context)._name();
      case 'nameAndAddress':
        return AppLocalizations.of(context)._nameAndAddress();
      case 'nameAndRegNumber':
        return AppLocalizations.of(context)._nameAndRegNumber();
      case 'notEqual':
        return AppLocalizations.of(context)._notEqual();
      case 'number':
        return AppLocalizations.of(context)._number();
      case 'regNumber':
        return AppLocalizations.of(context)._regNumber();
      case 'withdrawal':
        return AppLocalizations.of(context)._withdrawal();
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

  String _Account32Entities() {
    return Intl.message(
      'Account Entities',
      name: '_Account32Entities',
      args: [],
      desc: '',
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

  String _Balance() {
    return Intl.message(
      'Balance',
      name: '_Balance',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Bank() {
    return Intl.message(
      'Bank',
      name: '_Bank',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Bank32Accounts() {
    return Intl.message(
      'Bank Accounts',
      name: '_Bank32Accounts',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Bank32Entities() {
    return Intl.message(
      'Bank Entities',
      name: '_Bank32Entities',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Bank32Name() {
    return Intl.message(
      'Bank Name',
      name: '_Bank32Name',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Banks() {
    return Intl.message(
      'Banks',
      name: '_Banks',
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

  String _Companies() {
    return Intl.message(
      'Companies',
      name: '_Companies',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Company32Entities() {
    return Intl.message(
      'Company Entities',
      name: '_Company32Entities',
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

  String _Credit() {
    return Intl.message(
      'Credit',
      name: '_Credit',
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

  String _Deposit() {
    return Intl.message(
      'Deposit',
      name: '_Deposit',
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

  String _Form() {
    return Intl.message(
      'Form',
      name: '_Form',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Form324532Bank() {
    return Intl.message(
      'Form - Bank',
      name: '_Form324532Bank',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Form324532Bank32Account() {
    return Intl.message(
      'Form - Bank Account',
      name: '_Form324532Bank32Account',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Form324532Bank32Account32Info() {
    return Intl.message(
      'Form - Bank Account Info',
      name: '_Form324532Bank32Account32Info',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Form324532Bank32Info() {
    return Intl.message(
      'Form - Bank Info',
      name: '_Form324532Bank32Info',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Form324532Company() {
    return Intl.message(
      'Form - Company',
      name: '_Form324532Company',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Form324532Company32Info() {
    return Intl.message(
      'Form - Company Info',
      name: '_Form324532Company32Info',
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

  String _Main32Account() {
    return Intl.message(
      'Main Account',
      name: '_Main32Account',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Main32Bank32Account() {
    return Intl.message(
      'Main Bank Account',
      name: '_Main32Bank32Account',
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

  String _Name32And32Address() {
    return Intl.message(
      'Name And Address',
      name: '_Name32And32Address',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Name32And32Reg32Number() {
    return Intl.message(
      'Name And Reg Number',
      name: '_Name32And32Reg32Number',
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

  String _Number() {
    return Intl.message(
      'Number',
      name: '_Number',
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

  String _Please32make32sure32all32fields32are32filled32in32correctly46() {
    return Intl.message(
      'Please make sure all fields are filled in correctly.',
      name: '_Please32make32sure32all32fields32are32filled32in32correctly46',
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

  String _Refresh() {
    return Intl.message(
      'Refresh',
      name: '_Refresh',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Reg32Number() {
    return Intl.message(
      'Reg Number',
      name: '_Reg32Number',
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

  String _SCALE95VALIDATION95FAILED(String feature, String precision, String scale, String value) {
    return Intl.message(
      'Invalid scale.',
      name: '_SCALE95VALIDATION95FAILED',
      args: [feature, precision, scale, value],
      desc: 'Scale of decimal value is not supported.',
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

  String _Table() {
    return Intl.message(
      'Table',
      name: '_Table',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Table324532Bank() {
    return Intl.message(
      'Table - Bank',
      name: '_Table324532Bank',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Table324532Bank32Accounts() {
    return Intl.message(
      'Table - Bank Accounts',
      name: '_Table324532Bank32Accounts',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Table324532Banks() {
    return Intl.message(
      'Table - Banks',
      name: '_Table324532Banks',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Table324532Companies() {
    return Intl.message(
      'Table - Companies',
      name: '_Table324532Companies',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Table324532E32Accounts() {
    return Intl.message(
      'Table - E Accounts',
      name: '_Table324532E32Accounts',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Table324532E32Banks() {
    return Intl.message(
      'Table - E Banks',
      name: '_Table324532E32Banks',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Table324532E32Companies() {
    return Intl.message(
      'Table - E Companies',
      name: '_Table324532E32Companies',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _Table324532Main32Bank32Account() {
    return Intl.message(
      'Table - Main Bank Account',
      name: '_Table324532Main32Bank32Account',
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

  String _Withdrawal() {
    return Intl.message(
      'Withdrawal',
      name: '_Withdrawal',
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

  String _balance() {
    return Intl.message(
      'balance',
      name: '_balance',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _bankName() {
    return Intl.message(
      'bankName',
      name: '_bankName',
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

  String _contain() {
    return Intl.message(
      'contain',
      name: '_contain',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _credit() {
    return Intl.message(
      'credit',
      name: '_credit',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _deposit() {
    return Intl.message(
      'deposit',
      name: '_deposit',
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

  String _name() {
    return Intl.message(
      'name',
      name: '_name',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _nameAndAddress() {
    return Intl.message(
      'nameAndAddress',
      name: '_nameAndAddress',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _nameAndRegNumber() {
    return Intl.message(
      'nameAndRegNumber',
      name: '_nameAndRegNumber',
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

  String _number() {
    return Intl.message(
      'number',
      name: '_number',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _regNumber() {
    return Intl.message(
      'regNumber',
      name: '_regNumber',
      args: [],
      desc: '',
      locale: localeName,
    );
  }

  String _withdrawal() {
    return Intl.message(
      'withdrawal',
      name: '_withdrawal',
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
