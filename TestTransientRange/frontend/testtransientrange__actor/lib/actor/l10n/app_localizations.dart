
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: 'lib/'+#path(#application.actor.name)+'/l10n/app_localizations.dart'
// Overwrite: true
// Template name: flutter/lib/l10n/app_localizations.dart.hbs
// Application: TestTransientRange::Actor

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart';
import 'package:test_transient_range/actor/l10n/dart/messages_all.dart';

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

    static const List<Locale> supportedLocales = <Locale>[
        Locale('en', ''),
        Locale('hu', '')
    ];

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
          case 'Add Filter':
            return AppLocalizations.of(context)._Add32Filter();
          case 'BOUND_OPERATION_INSTANCE_NOT_FOUND':
            return AppLocalizations.of(context)._BOUND95OPERATION95INSTANCE95NOT95FOUND();
          case 'Back':
            return AppLocalizations.of(context)._Back();
          case 'CONVERSION_FAILED':
            return AppLocalizations.of(context)._CONVERSION95FAILED('','');
          case 'City':
            return AppLocalizations.of(context)._City();
          case 'Create':
            return AppLocalizations.of(context)._Create();
          case 'Delete':
            return AppLocalizations.of(context)._Delete();
          case 'Edit':
            return AppLocalizations.of(context)._Edit();
          case 'Form':
            return AppLocalizations.of(context)._Form();
          case 'Form - Decorate':
            return AppLocalizations.of(context)._Form324532Decorate();
          case 'Form - Window':
            return AppLocalizations.of(context)._Form324532Window();
          case 'Fruits':
            return AppLocalizations.of(context)._Fruits();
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
            return AppLocalizations.of(context)._MAX95LENGTH95VALIDATION95FAILED('','','');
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
          case 'NOT_ACCEPTED_BY_RANGE':
            return AppLocalizations.of(context)._NOT95ACCEPTED95BY95RANGE('','');
          case 'NULL_ITEM_IS_NOT_SUPPORTED':
            return AppLocalizations.of(context)._NULL95ITEM95IS95NOT95SUPPORTED('');
          case 'NULL_PARAMETER_ITEM_IS_NOT_SUPPORTED':
            return AppLocalizations.of(context)._NULL95PARAMETER95ITEM95IS95NOT95SUPPORTED('');
          case 'Next':
            return AppLocalizations.of(context)._Next();
          case 'No results':
            return AppLocalizations.of(context)._No32results();
          case 'PATTERN_VALIDATION_FAILED':
            return AppLocalizations.of(context)._PATTERN95VALIDATION95FAILED('','','');
          case 'PERMISSION_DENIED':
            return AppLocalizations.of(context)._PERMISSION95DENIED('','');
          case 'PRECISION_VALIDATION_FAILED':
            return AppLocalizations.of(context)._PRECISION95VALIDATION95FAILED('','','');
          case 'Please make sure all fields are filled in correctly.':
            return AppLocalizations.of(context)._Please32make32sure32all32fields32are32filled32in32correctly46();
          case 'Previous':
            return AppLocalizations.of(context)._Previous();
          case 'Quantity':
            return AppLocalizations.of(context)._Quantity();
          case 'Refresh':
            return AppLocalizations.of(context)._Refresh();
          case 'SCALE_VALIDATION_FAILED':
            return AppLocalizations.of(context)._SCALE95VALIDATION95FAILED('','','','');
          case 'Save':
            return AppLocalizations.of(context)._Save();
          case 'Search':
            return AppLocalizations.of(context)._Search();
          case 'Settings':
            return AppLocalizations.of(context)._Settings();
          case 'Size':
            return AppLocalizations.of(context)._Size();
          case 'Something went wrong. Please contact with the system admins.':
            return AppLocalizations.of(context)._Something32went32wrong4632Please32contact32with32the32system32admins46();
          case 'Successful operation':
            return AppLocalizations.of(context)._Successful32operation();
          case 'Sum':
            return AppLocalizations.of(context)._Sum();
          case 'TOO_FEW_ITEMS':
            return AppLocalizations.of(context)._TOO95FEW95ITEMS('','');
          case 'TOO_FEW_PARAMETERS':
            return AppLocalizations.of(context)._TOO95FEW95PARAMETERS('','');
          case 'TOO_MANY_ITEMS':
            return AppLocalizations.of(context)._TOO95MANY95ITEMS('','');
          case 'TOO_MANY_PARAMETERS':
            return AppLocalizations.of(context)._TOO95MANY95PARAMETERS('','');
          case 'Table':
            return AppLocalizations.of(context)._Table();
          case 'Table - Windows':
            return AppLocalizations.of(context)._Table324532Windows();
          case 'Type':
            return AppLocalizations.of(context)._Type();
          case 'View':
            return AppLocalizations.of(context)._View();
          case 'beginWith':
            return AppLocalizations.of(context)._beginWith();
          case 'called successfully':
            return AppLocalizations.of(context)._called32successfully();
          case 'cancel':
            return AppLocalizations.of(context)._cancel();
          case 'city':
            return AppLocalizations.of(context)._city();
          case 'contain':
            return AppLocalizations.of(context)._contain();
          case 'decorate':
            return AppLocalizations.of(context)._decorate();
          case 'equal':
            return AppLocalizations.of(context)._equal();
          case 'equals':
            return AppLocalizations.of(context)._equals();
          case 'greaterOrEqual':
            return AppLocalizations.of(context)._greaterOrEqual();
          case 'greaterThan':
            return AppLocalizations.of(context)._greaterThan();
          case 'large':
            return AppLocalizations.of(context)._large();
          case 'lessOrEqual':
            return AppLocalizations.of(context)._lessOrEqual();
          case 'lessThan':
            return AppLocalizations.of(context)._lessThan();
          case 'like':
            return AppLocalizations.of(context)._like();
          case 'matches':
            return AppLocalizations.of(context)._matches();
          case 'medium':
            return AppLocalizations.of(context)._medium();
          case 'notEqual':
            return AppLocalizations.of(context)._notEqual();
          case 'notEquals':
            return AppLocalizations.of(context)._notEquals();
          case 'quantity':
            return AppLocalizations.of(context)._quantity();
          case 'small':
            return AppLocalizations.of(context)._small();
          case 'submit':
            return AppLocalizations.of(context)._submit();
          case 'sum':
            return AppLocalizations.of(context)._sum();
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
        desc: 'Instance of bound operation has type that is not exposed to the given actor. (Actor is resolved by access token that will be changed later to be defined by base path of JAX-RS application.)',
        locale: localeName,
      );
    }
    String _ACCESS95DENIED95INVALID95TYPE() {
      return Intl.message(
        'Access denied.',
        name: '_ACCESS95DENIED95INVALID95TYPE',
        args: [],
        desc: 'Mapped transfer object type of bound operation does not match type of signed identifier. User might call an operation by identifier of different representation (transfer object type) of the requested instance.',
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
        desc: 'OAuth 2.0 access token to call an operation is not sent or incorrect. The same services are exposed to all actors so token data (Client ID) is used to detect the client application so invalid access tokens (missing &quot;Bearer &quot; prefix, invalid content) are ignored (causing this fault).',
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
    String _CONVERSION95FAILED(String feature,String value) {
      return Intl.message(
        'Conversion failed.',
        name: '_CONVERSION95FAILED',
        args: [feature,value],
        desc: 'Failed to convert attribute value to the expected type. Path expression is returned in location field.',
        locale: localeName,
      );
    }
    String _City() {
      return Intl.message(
        'City',
        name: '_City',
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
    String _Delete() {
      return Intl.message(
        'Delete',
        name: '_Delete',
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
    String _Form324532Decorate() {
      return Intl.message(
        'Form - Decorate',
        name: '_Form324532Decorate',
        args: [],
        desc: '',
        locale: localeName,
      );
    }
    String _Form324532Window() {
      return Intl.message(
        'Form - Window',
        name: '_Form324532Window',
        args: [],
        desc: '',
        locale: localeName,
      );
    }
    String _Fruits() {
      return Intl.message(
        'Fruits',
        name: '_Fruits',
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
    String _MAX95LENGTH95VALIDATION95FAILED(String feature,String maxLength,String value) {
      return Intl.message(
        'Value is too long.',
        name: '_MAX95LENGTH95VALIDATION95FAILED',
        args: [feature,maxLength,value],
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
    String _NOT95ACCEPTED95BY95RANGE(String identifier,String signedIdentifier) {
      return Intl.message(
        'Invalid reference.',
        name: '_NOT95ACCEPTED95BY95RANGE',
        args: [identifier,signedIdentifier],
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
    String _PATTERN95VALIDATION95FAILED(String feature,String pattern,String value) {
      return Intl.message(
        'Value does not match pattern.',
        name: '_PATTERN95VALIDATION95FAILED',
        args: [feature,pattern,value],
        desc: 'Value must match a regular expression defined by model.',
        locale: localeName,
      );
    }
    String _PERMISSION95DENIED(String missingPrivileges,String modelElement) {
      return Intl.message(
        'Permission denied.',
        name: '_PERMISSION95DENIED',
        args: [missingPrivileges,modelElement],
        desc: 'Some privileges (CREATE/UPDATE/DELETE) are missing from model element related to the given operation.',
        locale: localeName,
      );
    }
    String _PRECISION95VALIDATION95FAILED(String feature,String precision,String value) {
      return Intl.message(
        'Too many digits.',
        name: '_PRECISION95VALIDATION95FAILED',
        args: [feature,precision,value],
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
    String _Quantity() {
      return Intl.message(
        'Quantity',
        name: '_Quantity',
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
    String _SCALE95VALIDATION95FAILED(String feature,String precision,String scale,String value) {
      return Intl.message(
        'Invalid scale.',
        name: '_SCALE95VALIDATION95FAILED',
        args: [feature,precision,scale,value],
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
    String _Settings() {
      return Intl.message(
        'Settings',
        name: '_Settings',
        args: [],
        desc: '',
        locale: localeName,
      );
    }
    String _Size() {
      return Intl.message(
        'Size',
        name: '_Size',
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
    String _Sum() {
      return Intl.message(
        'Sum',
        name: '_Sum',
        args: [],
        desc: '',
        locale: localeName,
      );
    }
    String _TOO95FEW95ITEMS(String feature,String size) {
      return Intl.message(
        'Too few items in relation.',
        name: '_TOO95FEW95ITEMS',
        args: [feature,size],
        desc: 'Relation (path expression is returned in location field) needs a collection, request contains too few items.',
        locale: localeName,
      );
    }
    String _TOO95FEW95PARAMETERS(String feature,String size) {
      return Intl.message(
        'Too few items in parameter.',
        name: '_TOO95FEW95PARAMETERS',
        args: [feature,size],
        desc: 'Parameter (name is returned in location field) needs a collection, request contains too few items.',
        locale: localeName,
      );
    }
    String _TOO95MANY95ITEMS(String feature,String size) {
      return Intl.message(
        'Too many items in relation.',
        name: '_TOO95MANY95ITEMS',
        args: [feature,size],
        desc: 'Relation (path expression is returned in location field) needs a collection, request container too many items.',
        locale: localeName,
      );
    }
    String _TOO95MANY95PARAMETERS(String feature,String size) {
      return Intl.message(
        'Too many items in parameter.',
        name: '_TOO95MANY95PARAMETERS',
        args: [feature,size],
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
    String _Table324532Windows() {
      return Intl.message(
        'Table - Windows',
        name: '_Table324532Windows',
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
    String _View() {
      return Intl.message(
        'View',
        name: '_View',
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
    String _city() {
      return Intl.message(
        'city',
        name: '_city',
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
    String _decorate() {
      return Intl.message(
        'decorate',
        name: '_decorate',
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
    String _large() {
      return Intl.message(
        'large',
        name: '_large',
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
    String _medium() {
      return Intl.message(
        'medium',
        name: '_medium',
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
    String _quantity() {
      return Intl.message(
        'quantity',
        name: '_quantity',
        args: [],
        desc: '',
        locale: localeName,
      );
    }
    String _small() {
      return Intl.message(
        'small',
        name: '_small',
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
    String _sum() {
      return Intl.message(
        'sum',
        name: '_sum',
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
