// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouteGenerator
// **************************************************************************

// ignore_for_file: public_member_api_docs

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../store/package.dart';
import '../guards/auth_guard.dart';
import '../pages/package.dart';

class Routes {
  static const String actorBankAccountsTablePage = '/testoptionaltype-actor-bankaccounts-table';
  static const String _actorBankAccountsViewPage = '/testoptionaltype-actor-bankaccounts-view/:id';
  static String actorBankAccountsViewPage({@required dynamic id}) => '/testoptionaltype-actor-bankaccounts-view/$id';
  static const String actorBanksTablePage = '/testoptionaltype-actor-banks-table';
  static const String _actorBanksViewPage = '/testoptionaltype-actor-banks-view/:id';
  static String actorBanksViewPage({@required dynamic id}) => '/testoptionaltype-actor-banks-view/$id';
  static const String actorCompaniesTablePage = '/testoptionaltype-actor-companies-table';
  static const String _actorCompaniesViewPage = '/testoptionaltype-actor-companies-view/:id';
  static String actorCompaniesViewPage({@required dynamic id}) => '/testoptionaltype-actor-companies-view/$id';
  static const String actorEAccountsTablePage = '/testoptionaltype-actor-eaccounts-table';
  static const String _actorEAccountsViewPage = '/testoptionaltype-actor-eaccounts-view/:id';
  static String actorEAccountsViewPage({@required dynamic id}) => '/testoptionaltype-actor-eaccounts-view/$id';
  static const String actorEBanksTablePage = '/testoptionaltype-actor-ebanks-table';
  static const String _actorEBanksViewPage = '/testoptionaltype-actor-ebanks-view/:id';
  static String actorEBanksViewPage({@required dynamic id}) => '/testoptionaltype-actor-ebanks-view/$id';
  static const String actorECompaniesTablePage = '/testoptionaltype-actor-ecompanies-table';
  static const String _actorECompaniesViewPage = '/testoptionaltype-actor-ecompanies-view/:id';
  static String actorECompaniesViewPage({@required dynamic id}) => '/testoptionaltype-actor-ecompanies-view/$id';
  static const String actorDashboardPage = '/';
  static const String actorBankAccountsCreatePage = '/testoptionaltype-actor-bankaccounts-create';
  static const String actorBankAccountsUpdatePage = '/testoptionaltype-actor-bankaccounts-edit';
  static const String actorBanksCreatePage = '/testoptionaltype-actor-banks-create';
  static const String actorBanksUpdatePage = '/testoptionaltype-actor-banks-edit';
  static const String actorCompaniesCreatePage = '/testoptionaltype-actor-companies-create';
  static const String actorCompaniesUpdatePage = '/testoptionaltype-actor-companies-edit';
  static const String actorEAccountsCreatePage = '/testoptionaltype-actor-eaccounts-create';
  static const String actorEAccountsUpdatePage = '/testoptionaltype-actor-eaccounts-edit';
  static const String actorEBanksCreatePage = '/testoptionaltype-actor-ebanks-create';
  static const String actorEBanksUpdatePage = '/testoptionaltype-actor-ebanks-edit';
  static const String actorECompaniesCreatePage = '/testoptionaltype-actor-ecompanies-create';
  static const String actorECompaniesUpdatePage = '/testoptionaltype-actor-ecompanies-edit';
  static const String bankBankAccountsTablePage = '/testoptionaltype-bank-bankaccounts-table';
  static const String bankBankAccountsViewPage = '/testoptionaltype-bank-bankaccounts-view';
  static const String bankAccountBankTablePage = '/testoptionaltype-bankaccount-bank-table';
  static const String bankAccountBankViewPage = '/testoptionaltype-bankaccount-bank-view';
  static const String bankAccountInfoBankTablePage = '/testoptionaltype-bankaccountinfo-bank-table';
  static const String bankAccountInfoBankViewPage = '/testoptionaltype-bankaccountinfo-bank-view';
  static const String bankInfoBankAccountsCreatePage = '/testoptionaltype-bankinfo-bankaccounts-create';
  static const String bankInfoBankAccountsUpdatePage = '/testoptionaltype-bankinfo-bankaccounts-edit';
  static const String bankInfoBankAccountsTablePage = '/testoptionaltype-bankinfo-bankaccounts-table';
  static const String bankInfoBankAccountsViewPage = '/testoptionaltype-bankinfo-bankaccounts-view';
  static const String companyBankAccountsViewPage = '/testoptionaltype-company-bankaccounts-view';
  static const String companyMainBankAccountTablePage = '/testoptionaltype-company-mainbankaccount-table';
  static const String companyMainBankAccountViewPage = '/testoptionaltype-company-mainbankaccount-view';
  static const String companyInfoBankAccountsViewPage = '/testoptionaltype-companyinfo-bankaccounts-view';
  static const String companyInfoMainAccountViewPage = '/testoptionaltype-companyinfo-mainaccount-view';
  static const String testOptionalTypeActorSettingsPage = '/test-optional-type-actor-settings-page';
  static const String testOptionalTypeActorErrorPage = '/test-optional-type-actor-error-page';
  static const String testOptionalTypeActorBlankPage = '/test-optional-type-actor-blank-page';
  static const all = <String>{
    actorBankAccountsTablePage,
    _actorBankAccountsViewPage,
    actorBanksTablePage,
    _actorBanksViewPage,
    actorCompaniesTablePage,
    _actorCompaniesViewPage,
    actorEAccountsTablePage,
    _actorEAccountsViewPage,
    actorEBanksTablePage,
    _actorEBanksViewPage,
    actorECompaniesTablePage,
    _actorECompaniesViewPage,
    actorDashboardPage,
    actorBankAccountsCreatePage,
    actorBankAccountsUpdatePage,
    actorBanksCreatePage,
    actorBanksUpdatePage,
    actorCompaniesCreatePage,
    actorCompaniesUpdatePage,
    actorEAccountsCreatePage,
    actorEAccountsUpdatePage,
    actorEBanksCreatePage,
    actorEBanksUpdatePage,
    actorECompaniesCreatePage,
    actorECompaniesUpdatePage,
    bankBankAccountsTablePage,
    bankBankAccountsViewPage,
    bankAccountBankTablePage,
    bankAccountBankViewPage,
    bankAccountInfoBankTablePage,
    bankAccountInfoBankViewPage,
    bankInfoBankAccountsCreatePage,
    bankInfoBankAccountsUpdatePage,
    bankInfoBankAccountsTablePage,
    bankInfoBankAccountsViewPage,
    companyBankAccountsViewPage,
    companyMainBankAccountTablePage,
    companyMainBankAccountViewPage,
    companyInfoBankAccountsViewPage,
    companyInfoMainAccountViewPage,
    testOptionalTypeActorSettingsPage,
    testOptionalTypeActorErrorPage,
    testOptionalTypeActorBlankPage,
  };
}

class Router extends RouterBase {
  @override
  List<RouteDef> get routes => _routes;
  final _routes = <RouteDef>[
    RouteDef(Routes.actorBankAccountsTablePage, page: ActorBankAccountsTablePage, guards: [AuthGuard]),
    RouteDef(Routes._actorBankAccountsViewPage, page: ActorBankAccountsViewPage, guards: [AuthGuard]),
    RouteDef(Routes.actorBanksTablePage, page: ActorBanksTablePage, guards: [AuthGuard]),
    RouteDef(Routes._actorBanksViewPage, page: ActorBanksViewPage, guards: [AuthGuard]),
    RouteDef(Routes.actorCompaniesTablePage, page: ActorCompaniesTablePage, guards: [AuthGuard]),
    RouteDef(Routes._actorCompaniesViewPage, page: ActorCompaniesViewPage, guards: [AuthGuard]),
    RouteDef(Routes.actorEAccountsTablePage, page: ActorEAccountsTablePage, guards: [AuthGuard]),
    RouteDef(Routes._actorEAccountsViewPage, page: ActorEAccountsViewPage, guards: [AuthGuard]),
    RouteDef(Routes.actorEBanksTablePage, page: ActorEBanksTablePage, guards: [AuthGuard]),
    RouteDef(Routes._actorEBanksViewPage, page: ActorEBanksViewPage, guards: [AuthGuard]),
    RouteDef(Routes.actorECompaniesTablePage, page: ActorECompaniesTablePage, guards: [AuthGuard]),
    RouteDef(Routes._actorECompaniesViewPage, page: ActorECompaniesViewPage, guards: [AuthGuard]),
    RouteDef(Routes.actorDashboardPage, page: ActorDashboardPage, guards: [AuthGuard]),
    RouteDef(Routes.actorBankAccountsCreatePage, page: ActorBankAccountsCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorBankAccountsUpdatePage, page: ActorBankAccountsUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorBanksCreatePage, page: ActorBanksCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorBanksUpdatePage, page: ActorBanksUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorCompaniesCreatePage, page: ActorCompaniesCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorCompaniesUpdatePage, page: ActorCompaniesUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorEAccountsCreatePage, page: ActorEAccountsCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorEAccountsUpdatePage, page: ActorEAccountsUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorEBanksCreatePage, page: ActorEBanksCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorEBanksUpdatePage, page: ActorEBanksUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorECompaniesCreatePage, page: ActorECompaniesCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorECompaniesUpdatePage, page: ActorECompaniesUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.bankBankAccountsTablePage, page: BankBankAccountsTablePage, guards: [AuthGuard]),
    RouteDef(Routes.bankBankAccountsViewPage, page: BankBankAccountsViewPage, guards: [AuthGuard]),
    RouteDef(Routes.bankAccountBankTablePage, page: BankAccountBankTablePage, guards: [AuthGuard]),
    RouteDef(Routes.bankAccountBankViewPage, page: BankAccountBankViewPage, guards: [AuthGuard]),
    RouteDef(Routes.bankAccountInfoBankTablePage, page: BankAccountInfoBankTablePage, guards: [AuthGuard]),
    RouteDef(Routes.bankAccountInfoBankViewPage, page: BankAccountInfoBankViewPage, guards: [AuthGuard]),
    RouteDef(Routes.bankInfoBankAccountsCreatePage, page: BankInfoBankAccountsCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.bankInfoBankAccountsUpdatePage, page: BankInfoBankAccountsUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.bankInfoBankAccountsTablePage, page: BankInfoBankAccountsTablePage, guards: [AuthGuard]),
    RouteDef(Routes.bankInfoBankAccountsViewPage, page: BankInfoBankAccountsViewPage, guards: [AuthGuard]),
    RouteDef(Routes.companyBankAccountsViewPage, page: CompanyBankAccountsViewPage, guards: [AuthGuard]),
    RouteDef(Routes.companyMainBankAccountTablePage, page: CompanyMainBankAccountTablePage, guards: [AuthGuard]),
    RouteDef(Routes.companyMainBankAccountViewPage, page: CompanyMainBankAccountViewPage, guards: [AuthGuard]),
    RouteDef(Routes.companyInfoBankAccountsViewPage, page: CompanyInfoBankAccountsViewPage, guards: [AuthGuard]),
    RouteDef(Routes.companyInfoMainAccountViewPage, page: CompanyInfoMainAccountViewPage, guards: [AuthGuard]),
    RouteDef(Routes.testOptionalTypeActorSettingsPage, page: TestOptionalTypeActorSettingsPage),
    RouteDef(Routes.testOptionalTypeActorErrorPage, page: TestOptionalTypeActorErrorPage),
    RouteDef(Routes.testOptionalTypeActorBlankPage, page: TestOptionalTypeActorBlankPage),
  ];
  @override
  Map<Type, AutoRouteFactory> get pagesMap => _pagesMap;
  final _pagesMap = <Type, AutoRouteFactory>{
    ActorBankAccountsTablePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorBankAccountsTablePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorBankAccountsViewPage: (data) {
      final args = data.getArgs<ActorBankAccountsViewPageArguments>(
        orElse: () => ActorBankAccountsViewPageArguments(),
      );
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorBankAccountsViewPage(
          key: args.key,
          idParam: data.pathParams['id'].stringValue,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorBanksTablePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorBanksTablePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorBanksViewPage: (data) {
      final args = data.getArgs<ActorBanksViewPageArguments>(
        orElse: () => ActorBanksViewPageArguments(),
      );
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorBanksViewPage(
          key: args.key,
          idParam: data.pathParams['id'].stringValue,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorCompaniesTablePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorCompaniesTablePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorCompaniesViewPage: (data) {
      final args = data.getArgs<ActorCompaniesViewPageArguments>(
        orElse: () => ActorCompaniesViewPageArguments(),
      );
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorCompaniesViewPage(
          key: args.key,
          idParam: data.pathParams['id'].stringValue,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorEAccountsTablePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorEAccountsTablePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorEAccountsViewPage: (data) {
      final args = data.getArgs<ActorEAccountsViewPageArguments>(
        orElse: () => ActorEAccountsViewPageArguments(),
      );
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorEAccountsViewPage(
          key: args.key,
          idParam: data.pathParams['id'].stringValue,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorEBanksTablePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorEBanksTablePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorEBanksViewPage: (data) {
      final args = data.getArgs<ActorEBanksViewPageArguments>(
        orElse: () => ActorEBanksViewPageArguments(),
      );
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorEBanksViewPage(
          key: args.key,
          idParam: data.pathParams['id'].stringValue,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorECompaniesTablePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorECompaniesTablePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorECompaniesViewPage: (data) {
      final args = data.getArgs<ActorECompaniesViewPageArguments>(
        orElse: () => ActorECompaniesViewPageArguments(),
      );
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorECompaniesViewPage(
          key: args.key,
          idParam: data.pathParams['id'].stringValue,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorDashboardPage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorDashboardPage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorBankAccountsCreatePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => const ActorBankAccountsCreatePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorBankAccountsUpdatePage: (data) {
      final args = data.getArgs<ActorBankAccountsUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorBankAccountsUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorBanksCreatePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => const ActorBanksCreatePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorBanksUpdatePage: (data) {
      final args = data.getArgs<ActorBanksUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorBanksUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorCompaniesCreatePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => const ActorCompaniesCreatePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorCompaniesUpdatePage: (data) {
      final args = data.getArgs<ActorCompaniesUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorCompaniesUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorEAccountsCreatePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => const ActorEAccountsCreatePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorEAccountsUpdatePage: (data) {
      final args = data.getArgs<ActorEAccountsUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorEAccountsUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorEBanksCreatePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => const ActorEBanksCreatePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorEBanksUpdatePage: (data) {
      final args = data.getArgs<ActorEBanksUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorEBanksUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorECompaniesCreatePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => const ActorECompaniesCreatePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorECompaniesUpdatePage: (data) {
      final args = data.getArgs<ActorECompaniesUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorECompaniesUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    BankBankAccountsTablePage: (data) {
      final args = data.getArgs<BankBankAccountsTablePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => BankBankAccountsTablePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    BankBankAccountsViewPage: (data) {
      final args = data.getArgs<BankBankAccountsViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => BankBankAccountsViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    BankAccountBankTablePage: (data) {
      final args = data.getArgs<BankAccountBankTablePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => BankAccountBankTablePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    BankAccountBankViewPage: (data) {
      final args = data.getArgs<BankAccountBankViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => BankAccountBankViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    BankAccountInfoBankTablePage: (data) {
      final args = data.getArgs<BankAccountInfoBankTablePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => BankAccountInfoBankTablePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    BankAccountInfoBankViewPage: (data) {
      final args = data.getArgs<BankAccountInfoBankViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => BankAccountInfoBankViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    BankInfoBankAccountsCreatePage: (data) {
      final args = data.getArgs<BankInfoBankAccountsCreatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => BankInfoBankAccountsCreatePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    BankInfoBankAccountsUpdatePage: (data) {
      final args = data.getArgs<BankInfoBankAccountsUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => BankInfoBankAccountsUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    BankInfoBankAccountsTablePage: (data) {
      final args = data.getArgs<BankInfoBankAccountsTablePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => BankInfoBankAccountsTablePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    BankInfoBankAccountsViewPage: (data) {
      final args = data.getArgs<BankInfoBankAccountsViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => BankInfoBankAccountsViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    CompanyBankAccountsViewPage: (data) {
      final args = data.getArgs<CompanyBankAccountsViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => CompanyBankAccountsViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    CompanyMainBankAccountTablePage: (data) {
      final args = data.getArgs<CompanyMainBankAccountTablePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => CompanyMainBankAccountTablePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    CompanyMainBankAccountViewPage: (data) {
      final args = data.getArgs<CompanyMainBankAccountViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => CompanyMainBankAccountViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    CompanyInfoBankAccountsViewPage: (data) {
      final args = data.getArgs<CompanyInfoBankAccountsViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => CompanyInfoBankAccountsViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    CompanyInfoMainAccountViewPage: (data) {
      final args = data.getArgs<CompanyInfoMainAccountViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => CompanyInfoMainAccountViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestOptionalTypeActorSettingsPage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestOptionalTypeActorSettingsPage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestOptionalTypeActorErrorPage: (data) {
      final args = data.getArgs<TestOptionalTypeActorErrorPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestOptionalTypeActorErrorPage(
          errorCode: args.errorCode,
          errorMessage: args.errorMessage,
          errorDescription: args.errorDescription,
          stackTrace: args.stackTrace,
          icon: args.icon,
          title: args.title,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestOptionalTypeActorBlankPage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestOptionalTypeActorBlankPage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
  };
}

/// ************************************************************************
/// Arguments holder classes
/// *************************************************************************

/// ActorBankAccountsViewPage arguments holder class
class ActorBankAccountsViewPageArguments {
  final Key key;
  ActorBankAccountsViewPageArguments({this.key});
}

/// ActorBanksViewPage arguments holder class
class ActorBanksViewPageArguments {
  final Key key;
  ActorBanksViewPageArguments({this.key});
}

/// ActorCompaniesViewPage arguments holder class
class ActorCompaniesViewPageArguments {
  final Key key;
  ActorCompaniesViewPageArguments({this.key});
}

/// ActorEAccountsViewPage arguments holder class
class ActorEAccountsViewPageArguments {
  final Key key;
  ActorEAccountsViewPageArguments({this.key});
}

/// ActorEBanksViewPage arguments holder class
class ActorEBanksViewPageArguments {
  final Key key;
  ActorEBanksViewPageArguments({this.key});
}

/// ActorECompaniesViewPage arguments holder class
class ActorECompaniesViewPageArguments {
  final Key key;
  ActorECompaniesViewPageArguments({this.key});
}

/// ActorBankAccountsUpdatePage arguments holder class
class ActorBankAccountsUpdatePageArguments {
  final Key key;
  final BankAccountInfoStore targetStore;
  ActorBankAccountsUpdatePageArguments({this.key, @required this.targetStore});
}

/// ActorBanksUpdatePage arguments holder class
class ActorBanksUpdatePageArguments {
  final Key key;
  final BankInfoStore targetStore;
  ActorBanksUpdatePageArguments({this.key, @required this.targetStore});
}

/// ActorCompaniesUpdatePage arguments holder class
class ActorCompaniesUpdatePageArguments {
  final Key key;
  final CompanyInfoStore targetStore;
  ActorCompaniesUpdatePageArguments({this.key, @required this.targetStore});
}

/// ActorEAccountsUpdatePage arguments holder class
class ActorEAccountsUpdatePageArguments {
  final Key key;
  final BankAccountStore targetStore;
  ActorEAccountsUpdatePageArguments({this.key, @required this.targetStore});
}

/// ActorEBanksUpdatePage arguments holder class
class ActorEBanksUpdatePageArguments {
  final Key key;
  final BankStore targetStore;
  ActorEBanksUpdatePageArguments({this.key, @required this.targetStore});
}

/// ActorECompaniesUpdatePage arguments holder class
class ActorECompaniesUpdatePageArguments {
  final Key key;
  final CompanyStore targetStore;
  ActorECompaniesUpdatePageArguments({this.key, @required this.targetStore});
}

/// BankBankAccountsTablePage arguments holder class
class BankBankAccountsTablePageArguments {
  final Key key;
  final BankStore ownerStore;
  BankBankAccountsTablePageArguments({this.key, @required this.ownerStore});
}

/// BankBankAccountsViewPage arguments holder class
class BankBankAccountsViewPageArguments {
  final Key key;
  final BankAccountStore targetStore;
  final BankStore ownerStore;
  BankBankAccountsViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// BankAccountBankTablePage arguments holder class
class BankAccountBankTablePageArguments {
  final Key key;
  final BankAccountStore ownerStore;
  BankAccountBankTablePageArguments({this.key, @required this.ownerStore});
}

/// BankAccountBankViewPage arguments holder class
class BankAccountBankViewPageArguments {
  final Key key;
  final BankStore targetStore;
  final BankAccountStore ownerStore;
  BankAccountBankViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// BankAccountInfoBankTablePage arguments holder class
class BankAccountInfoBankTablePageArguments {
  final Key key;
  final BankAccountInfoStore ownerStore;
  BankAccountInfoBankTablePageArguments({this.key, @required this.ownerStore});
}

/// BankAccountInfoBankViewPage arguments holder class
class BankAccountInfoBankViewPageArguments {
  final Key key;
  final BankInfoStore targetStore;
  final BankAccountInfoStore ownerStore;
  BankAccountInfoBankViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// BankInfoBankAccountsCreatePage arguments holder class
class BankInfoBankAccountsCreatePageArguments {
  final Key key;
  final BankInfoStore ownerStore;
  BankInfoBankAccountsCreatePageArguments({this.key, @required this.ownerStore});
}

/// BankInfoBankAccountsUpdatePage arguments holder class
class BankInfoBankAccountsUpdatePageArguments {
  final Key key;
  final BankAccountInfoStore targetStore;
  BankInfoBankAccountsUpdatePageArguments({this.key, @required this.targetStore});
}

/// BankInfoBankAccountsTablePage arguments holder class
class BankInfoBankAccountsTablePageArguments {
  final Key key;
  final BankInfoStore ownerStore;
  BankInfoBankAccountsTablePageArguments({this.key, @required this.ownerStore});
}

/// BankInfoBankAccountsViewPage arguments holder class
class BankInfoBankAccountsViewPageArguments {
  final Key key;
  final BankAccountInfoStore targetStore;
  final BankInfoStore ownerStore;
  BankInfoBankAccountsViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// CompanyBankAccountsViewPage arguments holder class
class CompanyBankAccountsViewPageArguments {
  final Key key;
  final BankAccountStore targetStore;
  final CompanyStore ownerStore;
  CompanyBankAccountsViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// CompanyMainBankAccountTablePage arguments holder class
class CompanyMainBankAccountTablePageArguments {
  final Key key;
  final CompanyStore ownerStore;
  CompanyMainBankAccountTablePageArguments({this.key, @required this.ownerStore});
}

/// CompanyMainBankAccountViewPage arguments holder class
class CompanyMainBankAccountViewPageArguments {
  final Key key;
  final BankAccountStore targetStore;
  final CompanyStore ownerStore;
  CompanyMainBankAccountViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// CompanyInfoBankAccountsViewPage arguments holder class
class CompanyInfoBankAccountsViewPageArguments {
  final Key key;
  final BankAccountInfoStore targetStore;
  final CompanyInfoStore ownerStore;
  CompanyInfoBankAccountsViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// CompanyInfoMainAccountViewPage arguments holder class
class CompanyInfoMainAccountViewPageArguments {
  final Key key;
  final BankAccountInfoStore targetStore;
  final CompanyInfoStore ownerStore;
  CompanyInfoMainAccountViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// TestOptionalTypeActorErrorPage arguments holder class
class TestOptionalTypeActorErrorPageArguments {
  final int errorCode;
  final String errorMessage;
  final String errorDescription;
  final String stackTrace;
  final Icon icon;
  final String title;
  TestOptionalTypeActorErrorPageArguments({this.errorCode, @required this.errorMessage, this.errorDescription, this.stackTrace, this.icon, this.title});
}
