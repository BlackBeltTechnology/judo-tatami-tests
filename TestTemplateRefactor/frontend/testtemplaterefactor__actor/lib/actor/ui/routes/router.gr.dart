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
  static const String actorDentistsTablePage = '/testtemplaterefactor-actor-dentists-table';
  static const String _actorDentistsViewPage = '/testtemplaterefactor-actor-dentists-view/:id';
  static String actorDentistsViewPage({@required dynamic id}) => '/testtemplaterefactor-actor-dentists-view/$id';
  static const String actorFarmersTablePage = '/testtemplaterefactor-actor-farmers-table';
  static const String _actorFarmersViewPage = '/testtemplaterefactor-actor-farmers-view/:id';
  static String actorFarmersViewPage({@required dynamic id}) => '/testtemplaterefactor-actor-farmers-view/$id';
  static const String actorHairDressersTablePage = '/testtemplaterefactor-actor-hairdressers-table';
  static const String _actorHairDressersViewPage = '/testtemplaterefactor-actor-hairdressers-view/:id';
  static String actorHairDressersViewPage({@required dynamic id}) => '/testtemplaterefactor-actor-hairdressers-view/$id';
  static const String actorOwnersTablePage = '/testtemplaterefactor-actor-owners-table';
  static const String _actorOwnersViewPage = '/testtemplaterefactor-actor-owners-view/:id';
  static String actorOwnersViewPage({@required dynamic id}) => '/testtemplaterefactor-actor-owners-view/$id';
  static const String actorDashboardPage = '/';
  static const String actorDentistsCreatePage = '/testtemplaterefactor-actor-dentists-create';
  static const String actorDentistsUpdatePage = '/testtemplaterefactor-actor-dentists-edit';
  static const String actorFarmersCreatePage = '/testtemplaterefactor-actor-farmers-create';
  static const String actorFarmersUpdatePage = '/testtemplaterefactor-actor-farmers-edit';
  static const String actorHairDressersCreatePage = '/testtemplaterefactor-actor-hairdressers-create';
  static const String actorHairDressersUpdatePage = '/testtemplaterefactor-actor-hairdressers-edit';
  static const String actorOwnersCreatePage = '/testtemplaterefactor-actor-owners-create';
  static const String actorOwnersUpdatePage = '/testtemplaterefactor-actor-owners-edit';
  static const String dentistShopsViewPage = '/testtemplaterefactor-dentist-shops-view';
  static const String dentistShopsStrangeNameRelationViewPage = '/testtemplaterefactor-dentist-shops-strange-namerelation-view';
  static const String farmerShopsCreatePage = '/testtemplaterefactor-farmer-shops-create';
  static const String farmerShopsUpdatePage = '/testtemplaterefactor-farmer-shops-edit';
  static const String farmerShopsViewPage = '/testtemplaterefactor-farmer-shops-view';
  static const String hairDresserShopsViewPage = '/testtemplaterefactor-hairdresser-shops-view';
  static const String ownerInfoShopsViewPage = '/testtemplaterefactor-ownerinfo-shops-view';
  static const String testTemplateRefactorActorSettingsPage = '/test-template-refactor-actor-settings-page';
  static const String testTemplateRefactorActorErrorPage = '/test-template-refactor-actor-error-page';
  static const String testTemplateRefactorActorBlankPage = '/test-template-refactor-actor-blank-page';
  static const all = <String>{
    actorDentistsTablePage,
    _actorDentistsViewPage,
    actorFarmersTablePage,
    _actorFarmersViewPage,
    actorHairDressersTablePage,
    _actorHairDressersViewPage,
    actorOwnersTablePage,
    _actorOwnersViewPage,
    actorDashboardPage,
    actorDentistsCreatePage,
    actorDentistsUpdatePage,
    actorFarmersCreatePage,
    actorFarmersUpdatePage,
    actorHairDressersCreatePage,
    actorHairDressersUpdatePage,
    actorOwnersCreatePage,
    actorOwnersUpdatePage,
    dentistShopsViewPage,
    dentistShopsStrangeNameRelationViewPage,
    farmerShopsCreatePage,
    farmerShopsUpdatePage,
    farmerShopsViewPage,
    hairDresserShopsViewPage,
    ownerInfoShopsViewPage,
    testTemplateRefactorActorSettingsPage,
    testTemplateRefactorActorErrorPage,
    testTemplateRefactorActorBlankPage,
  };
}

class Router extends RouterBase {
  @override
  List<RouteDef> get routes => _routes;
  final _routes = <RouteDef>[
    RouteDef(Routes.actorDentistsTablePage, page: ActorDentistsTablePage, guards: [AuthGuard]),
    RouteDef(Routes._actorDentistsViewPage, page: ActorDentistsViewPage, guards: [AuthGuard]),
    RouteDef(Routes.actorFarmersTablePage, page: ActorFarmersTablePage, guards: [AuthGuard]),
    RouteDef(Routes._actorFarmersViewPage, page: ActorFarmersViewPage, guards: [AuthGuard]),
    RouteDef(Routes.actorHairDressersTablePage, page: ActorHairDressersTablePage, guards: [AuthGuard]),
    RouteDef(Routes._actorHairDressersViewPage, page: ActorHairDressersViewPage, guards: [AuthGuard]),
    RouteDef(Routes.actorOwnersTablePage, page: ActorOwnersTablePage, guards: [AuthGuard]),
    RouteDef(Routes._actorOwnersViewPage, page: ActorOwnersViewPage, guards: [AuthGuard]),
    RouteDef(Routes.actorDashboardPage, page: ActorDashboardPage, guards: [AuthGuard]),
    RouteDef(Routes.actorDentistsCreatePage, page: ActorDentistsCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorDentistsUpdatePage, page: ActorDentistsUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorFarmersCreatePage, page: ActorFarmersCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorFarmersUpdatePage, page: ActorFarmersUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorHairDressersCreatePage, page: ActorHairDressersCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorHairDressersUpdatePage, page: ActorHairDressersUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorOwnersCreatePage, page: ActorOwnersCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorOwnersUpdatePage, page: ActorOwnersUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.dentistShopsViewPage, page: DentistShopsViewPage, guards: [AuthGuard]),
    RouteDef(Routes.dentistShopsStrangeNameRelationViewPage, page: DentistShopsStrangeNameRelationViewPage, guards: [AuthGuard]),
    RouteDef(Routes.farmerShopsCreatePage, page: FarmerShopsCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.farmerShopsUpdatePage, page: FarmerShopsUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.farmerShopsViewPage, page: FarmerShopsViewPage, guards: [AuthGuard]),
    RouteDef(Routes.hairDresserShopsViewPage, page: HairDresserShopsViewPage, guards: [AuthGuard]),
    RouteDef(Routes.ownerInfoShopsViewPage, page: OwnerInfoShopsViewPage, guards: [AuthGuard]),
    RouteDef(Routes.testTemplateRefactorActorSettingsPage, page: TestTemplateRefactorActorSettingsPage),
    RouteDef(Routes.testTemplateRefactorActorErrorPage, page: TestTemplateRefactorActorErrorPage),
    RouteDef(Routes.testTemplateRefactorActorBlankPage, page: TestTemplateRefactorActorBlankPage),
  ];
  @override
  Map<Type, AutoRouteFactory> get pagesMap => _pagesMap;
  final _pagesMap = <Type, AutoRouteFactory>{
    ActorDentistsTablePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorDentistsTablePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorDentistsViewPage: (data) {
      final args = data.getArgs<ActorDentistsViewPageArguments>(
        orElse: () => ActorDentistsViewPageArguments(),
      );
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorDentistsViewPage(
          key: args.key,
          idParam: data.pathParams['id'].stringValue,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorFarmersTablePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorFarmersTablePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorFarmersViewPage: (data) {
      final args = data.getArgs<ActorFarmersViewPageArguments>(
        orElse: () => ActorFarmersViewPageArguments(),
      );
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorFarmersViewPage(
          key: args.key,
          idParam: data.pathParams['id'].stringValue,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorHairDressersTablePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorHairDressersTablePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorHairDressersViewPage: (data) {
      final args = data.getArgs<ActorHairDressersViewPageArguments>(
        orElse: () => ActorHairDressersViewPageArguments(),
      );
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorHairDressersViewPage(
          key: args.key,
          idParam: data.pathParams['id'].stringValue,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorOwnersTablePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorOwnersTablePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorOwnersViewPage: (data) {
      final args = data.getArgs<ActorOwnersViewPageArguments>(
        orElse: () => ActorOwnersViewPageArguments(),
      );
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorOwnersViewPage(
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
    ActorDentistsCreatePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => const ActorDentistsCreatePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorDentistsUpdatePage: (data) {
      final args = data.getArgs<ActorDentistsUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorDentistsUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorFarmersCreatePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => const ActorFarmersCreatePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorFarmersUpdatePage: (data) {
      final args = data.getArgs<ActorFarmersUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorFarmersUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorHairDressersCreatePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => const ActorHairDressersCreatePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorHairDressersUpdatePage: (data) {
      final args = data.getArgs<ActorHairDressersUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorHairDressersUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorOwnersCreatePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => const ActorOwnersCreatePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorOwnersUpdatePage: (data) {
      final args = data.getArgs<ActorOwnersUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorOwnersUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    DentistShopsViewPage: (data) {
      final args = data.getArgs<DentistShopsViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => DentistShopsViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    DentistShopsStrangeNameRelationViewPage: (data) {
      final args = data.getArgs<DentistShopsStrangeNameRelationViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => DentistShopsStrangeNameRelationViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    FarmerShopsCreatePage: (data) {
      final args = data.getArgs<FarmerShopsCreatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => FarmerShopsCreatePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    FarmerShopsUpdatePage: (data) {
      final args = data.getArgs<FarmerShopsUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => FarmerShopsUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    FarmerShopsViewPage: (data) {
      final args = data.getArgs<FarmerShopsViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => FarmerShopsViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    HairDresserShopsViewPage: (data) {
      final args = data.getArgs<HairDresserShopsViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => HairDresserShopsViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    OwnerInfoShopsViewPage: (data) {
      final args = data.getArgs<OwnerInfoShopsViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => OwnerInfoShopsViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTemplateRefactorActorSettingsPage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTemplateRefactorActorSettingsPage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTemplateRefactorActorErrorPage: (data) {
      final args = data.getArgs<TestTemplateRefactorActorErrorPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTemplateRefactorActorErrorPage(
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
    TestTemplateRefactorActorBlankPage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTemplateRefactorActorBlankPage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
  };
}

/// ************************************************************************
/// Arguments holder classes
/// *************************************************************************

/// ActorDentistsViewPage arguments holder class
class ActorDentistsViewPageArguments {
  final Key key;
  ActorDentistsViewPageArguments({this.key});
}

/// ActorFarmersViewPage arguments holder class
class ActorFarmersViewPageArguments {
  final Key key;
  ActorFarmersViewPageArguments({this.key});
}

/// ActorHairDressersViewPage arguments holder class
class ActorHairDressersViewPageArguments {
  final Key key;
  ActorHairDressersViewPageArguments({this.key});
}

/// ActorOwnersViewPage arguments holder class
class ActorOwnersViewPageArguments {
  final Key key;
  ActorOwnersViewPageArguments({this.key});
}

/// ActorDentistsUpdatePage arguments holder class
class ActorDentistsUpdatePageArguments {
  final Key key;
  final DentistStore targetStore;
  ActorDentistsUpdatePageArguments({this.key, @required this.targetStore});
}

/// ActorFarmersUpdatePage arguments holder class
class ActorFarmersUpdatePageArguments {
  final Key key;
  final FarmerStore targetStore;
  ActorFarmersUpdatePageArguments({this.key, @required this.targetStore});
}

/// ActorHairDressersUpdatePage arguments holder class
class ActorHairDressersUpdatePageArguments {
  final Key key;
  final HairDresserStore targetStore;
  ActorHairDressersUpdatePageArguments({this.key, @required this.targetStore});
}

/// ActorOwnersUpdatePage arguments holder class
class ActorOwnersUpdatePageArguments {
  final Key key;
  final OwnerInfoStore targetStore;
  ActorOwnersUpdatePageArguments({this.key, @required this.targetStore});
}

/// DentistShopsViewPage arguments holder class
class DentistShopsViewPageArguments {
  final Key key;
  final StrangePackageNameShopsServicesMedicalServicesDentalClinicStore targetStore;
  final DentistStore ownerStore;
  DentistShopsViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// DentistShopsStrangeNameRelationViewPage arguments holder class
class DentistShopsStrangeNameRelationViewPageArguments {
  final Key key;
  final StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore targetStore;
  final DentistStore ownerStore;
  DentistShopsStrangeNameRelationViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// FarmerShopsCreatePage arguments holder class
class FarmerShopsCreatePageArguments {
  final Key key;
  final FarmerStore ownerStore;
  FarmerShopsCreatePageArguments({this.key, @required this.ownerStore});
}

/// FarmerShopsUpdatePage arguments holder class
class FarmerShopsUpdatePageArguments {
  final Key key;
  final StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore;
  FarmerShopsUpdatePageArguments({this.key, @required this.targetStore});
}

/// FarmerShopsViewPage arguments holder class
class FarmerShopsViewPageArguments {
  final Key key;
  final StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore;
  final FarmerStore ownerStore;
  FarmerShopsViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// HairDresserShopsViewPage arguments holder class
class HairDresserShopsViewPageArguments {
  final Key key;
  final StrangePackageNameShopsServicesHairSalonStore targetStore;
  final HairDresserStore ownerStore;
  HairDresserShopsViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// OwnerInfoShopsViewPage arguments holder class
class OwnerInfoShopsViewPageArguments {
  final Key key;
  final StrangePackageNameShopsGiftShopStore targetStore;
  final OwnerInfoStore ownerStore;
  OwnerInfoShopsViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// TestTemplateRefactorActorErrorPage arguments holder class
class TestTemplateRefactorActorErrorPageArguments {
  final int errorCode;
  final String errorMessage;
  final String errorDescription;
  final String stackTrace;
  final Icon icon;
  final String title;
  TestTemplateRefactorActorErrorPageArguments({this.errorCode, @required this.errorMessage, this.errorDescription, this.stackTrace, this.icon, this.title});
}
