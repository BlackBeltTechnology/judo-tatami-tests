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
  static const String actorFloristsTablePage = '/testoperationparameters-actor-florists-table';
  static const String _actorFloristsViewPage = '/testoperationparameters-actor-florists-view/:id';
  static String actorFloristsViewPage({@required dynamic id}) => '/testoperationparameters-actor-florists-view/$id';
  static const String actorGardenersTablePage = '/testoperationparameters-actor-gardeners-table';
  static const String _actorGardenersViewPage = '/testoperationparameters-actor-gardeners-view/:id';
  static String actorGardenersViewPage({@required dynamic id}) => '/testoperationparameters-actor-gardeners-view/$id';
  static const String actorGardensTablePage = '/testoperationparameters-actor-gardens-table';
  static const String _actorGardensViewPage = '/testoperationparameters-actor-gardens-view/:id';
  static String actorGardensViewPage({@required dynamic id}) => '/testoperationparameters-actor-gardens-view/$id';
  static const String actorDashboardPage = '/';
  static const String actorFloristsCreatePage = '/testoperationparameters-actor-florists-create';
  static const String actorFloristsUpdatePage = '/testoperationparameters-actor-florists-edit';
  static const String actorGardenersCreatePage = '/testoperationparameters-actor-gardeners-create';
  static const String actorGardenersUpdatePage = '/testoperationparameters-actor-gardeners-edit';
  static const String actorGardensCreatePage = '/testoperationparameters-actor-gardens-create';
  static const String actorGardensUpdatePage = '/testoperationparameters-actor-gardens-edit';
  static const String bouquetDecorationViewPage = '/testoperationparameters-bouquet-decoration-view';
  static const String bouquetFlowersCreatePage = '/testoperationparameters-bouquet-flowers-create';
  static const String bouquetFlowersUpdatePage = '/testoperationparameters-bouquet-flowers-edit';
  static const String bouquetFlowersViewPage = '/testoperationparameters-bouquet-flowers-view';
  static const String bouquetOriginTablePage = '/testoperationparameters-bouquet-origin-table';
  static const String bouquetOriginViewPage = '/testoperationparameters-bouquet-origin-view';
  static const String bouquetRedFlowersUpdatePage = '/testoperationparameters-bouquet-redflowers-edit';
  static const String bouquetRedFlowersTablePage = '/testoperationparameters-bouquet-redflowers-table';
  static const String bouquetRedFlowersViewPage = '/testoperationparameters-bouquet-redflowers-view';
  static const String bouquetPlanFlowersViewPage = '/testoperationparameters-bouquetplan-flowers-view';
  static const String bouquetPlanRosesViewPage = '/testoperationparameters-bouquetplan-roses-view';
  static const String floristInfoCreateBouquetOperationOutputPage = '/testoperationparameters-floristinfo-createbouquet-output';
  static const String floristInfoCreateBouquetPlanOperationOutputPage = '/testoperationparameters-floristinfo-createbouquetplan-output';
  static const String floristInfoDecorateGardenOperationOutputPage = '/testoperationparameters-floristinfo-decorategarden-output';
  static const String flowerGardenEquipmentViewPage = '/testoperationparameters-flowergarden-equipment-view';
  static const String flowerGardenExtraGnomeViewPage = '/testoperationparameters-flowergarden-extragnome-view';
  static const String flowerGardenFlowersViewPage = '/testoperationparameters-flowergarden-flowers-view';
  static const String flowerGardenGnomeViewPage = '/testoperationparameters-flowergarden-gnome-view';
  static const String flowerGardenLawnViewPage = '/testoperationparameters-flowergarden-lawn-view';
  static const String flowerGardenRedFlowersViewPage = '/testoperationparameters-flowergarden-redflowers-view';
  static const String gardenEquipmentTablePage = '/testoperationparameters-garden-equipment-table';
  static const String gardenEquipmentViewPage = '/testoperationparameters-garden-equipment-view';
  static const String gardenExtraGnomeTablePage = '/testoperationparameters-garden-extragnome-table';
  static const String gardenExtraGnomeViewPage = '/testoperationparameters-garden-extragnome-view';
  static const String gardenFirstWorkingEquipmentTablePage = '/testoperationparameters-garden-firstworkingequipment-table';
  static const String gardenFirstWorkingEquipmentViewPage = '/testoperationparameters-garden-firstworkingequipment-view';
  static const String gardenFlowersCreatePage = '/testoperationparameters-garden-flowers-create';
  static const String gardenFlowersUpdatePage = '/testoperationparameters-garden-flowers-edit';
  static const String gardenFlowersViewPage = '/testoperationparameters-garden-flowers-view';
  static const String gardenGnomeViewPage = '/testoperationparameters-garden-gnome-view';
  static const String gardenLawnTablePage = '/testoperationparameters-garden-lawn-table';
  static const String gardenLawnViewPage = '/testoperationparameters-garden-lawn-view';
  static const String gardenRedFlowersUpdatePage = '/testoperationparameters-garden-redflowers-edit';
  static const String gardenRedFlowersTablePage = '/testoperationparameters-garden-redflowers-table';
  static const String gardenRedFlowersViewPage = '/testoperationparameters-garden-redflowers-view';
  static const String gardenWorkingEquipmentTablePage = '/testoperationparameters-garden-workingequipment-table';
  static const String gardenWorkingEquipmentViewPage = '/testoperationparameters-garden-workingequipment-view';
  static const String gardenInfoDaisiesViewPage = '/testoperationparameters-gardeninfo-daisies-view';
  static const String gardenInfoDelicateFlowersViewPage = '/testoperationparameters-gardeninfo-delicateflowers-view';
  static const String gardenInfoEquipmentTablePage = '/testoperationparameters-gardeninfo-equipment-table';
  static const String gardenInfoEquipmentViewPage = '/testoperationparameters-gardeninfo-equipment-view';
  static const String gardenInfoExtraGnomeTablePage = '/testoperationparameters-gardeninfo-extragnome-table';
  static const String gardenInfoExtraGnomeViewPage = '/testoperationparameters-gardeninfo-extragnome-view';
  static const String gardenInfoFirstWorkingEquipmentTablePage = '/testoperationparameters-gardeninfo-firstworkingequipment-table';
  static const String gardenInfoFirstWorkingEquipmentViewPage = '/testoperationparameters-gardeninfo-firstworkingequipment-view';
  static const String gardenInfoFlowersViewPage = '/testoperationparameters-gardeninfo-flowers-view';
  static const String gardenInfoGnomeViewPage = '/testoperationparameters-gardeninfo-gnome-view';
  static const String gardenInfoLawnViewPage = '/testoperationparameters-gardeninfo-lawn-view';
  static const String gardenInfoOneDaisyTablePage = '/testoperationparameters-gardeninfo-onedaisy-table';
  static const String gardenInfoOneDaisyViewPage = '/testoperationparameters-gardeninfo-onedaisy-view';
  static const String gardenInfoRedFlowersViewPage = '/testoperationparameters-gardeninfo-redflowers-view';
  static const String gardenInfoWelcomeFlowerViewPage = '/testoperationparameters-gardeninfo-welcomeflower-view';
  static const String gardenInfoWorkingEquipmentViewPage = '/testoperationparameters-gardeninfo-workingequipment-view';
  static const String gardenPlanAllFlowersViewPage = '/testoperationparameters-gardenplan-allflowers-view';
  static const String gardenPlanAnyGnomeViewPage = '/testoperationparameters-gardenplan-anygnome-view';
  static const String gardenPlanFlowersViewPage = '/testoperationparameters-gardenplan-flowers-view';
  static const String gardenPlanGnomeViewPage = '/testoperationparameters-gardenplan-gnome-view';
  static const String gardenerInfoCreateGardenOperationInputPage = '/testoperationparameters-gardenerinfo-creategarden-input';
  static const String gardenerInfoGrowFlowersOperationInputPage = '/testoperationparameters-gardenerinfo-growflowers-input';
  static const String gardenerInfoMownTheLawnOperationInputPage = '/testoperationparameters-gardenerinfo-mownthelawn-input';
  static const String gardenerInfoPickFlowersOperationInputPage = '/testoperationparameters-gardenerinfo-pickflowers-input';
  static const String gardenerInfoPickFlowersOperationOutputPage = '/testoperationparameters-gardenerinfo-pickflowers-output';
  static const String lawnExtraGnomeTablePage = '/testoperationparameters-lawn-extragnome-table';
  static const String lawnExtraGnomeViewPage = '/testoperationparameters-lawn-extragnome-view';
  static const String lawnFlowersCreatePage = '/testoperationparameters-lawn-flowers-create';
  static const String lawnFlowersUpdatePage = '/testoperationparameters-lawn-flowers-edit';
  static const String lawnFlowersViewPage = '/testoperationparameters-lawn-flowers-view';
  static const String lawnGnomeViewPage = '/testoperationparameters-lawn-gnome-view';
  static const String lawnNeighboursTablePage = '/testoperationparameters-lawn-neighbours-table';
  static const String lawnNeighboursViewPage = '/testoperationparameters-lawn-neighbours-view';
  static const String lawnRedFlowersUpdatePage = '/testoperationparameters-lawn-redflowers-edit';
  static const String lawnRedFlowersTablePage = '/testoperationparameters-lawn-redflowers-table';
  static const String lawnRedFlowersViewPage = '/testoperationparameters-lawn-redflowers-view';
  static const String testOperationParametersActorSettingsPage = '/test-operation-parameters-actor-settings-page';
  static const String testOperationParametersActorErrorPage = '/test-operation-parameters-actor-error-page';
  static const String testOperationParametersActorBlankPage = '/test-operation-parameters-actor-blank-page';
  static const all = <String>{
    actorFloristsTablePage,
    _actorFloristsViewPage,
    actorGardenersTablePage,
    _actorGardenersViewPage,
    actorGardensTablePage,
    _actorGardensViewPage,
    actorDashboardPage,
    actorFloristsCreatePage,
    actorFloristsUpdatePage,
    actorGardenersCreatePage,
    actorGardenersUpdatePage,
    actorGardensCreatePage,
    actorGardensUpdatePage,
    bouquetDecorationViewPage,
    bouquetFlowersCreatePage,
    bouquetFlowersUpdatePage,
    bouquetFlowersViewPage,
    bouquetOriginTablePage,
    bouquetOriginViewPage,
    bouquetRedFlowersUpdatePage,
    bouquetRedFlowersTablePage,
    bouquetRedFlowersViewPage,
    bouquetPlanFlowersViewPage,
    bouquetPlanRosesViewPage,
    floristInfoCreateBouquetOperationOutputPage,
    floristInfoCreateBouquetPlanOperationOutputPage,
    floristInfoDecorateGardenOperationOutputPage,
    flowerGardenEquipmentViewPage,
    flowerGardenExtraGnomeViewPage,
    flowerGardenFlowersViewPage,
    flowerGardenGnomeViewPage,
    flowerGardenLawnViewPage,
    flowerGardenRedFlowersViewPage,
    gardenEquipmentTablePage,
    gardenEquipmentViewPage,
    gardenExtraGnomeTablePage,
    gardenExtraGnomeViewPage,
    gardenFirstWorkingEquipmentTablePage,
    gardenFirstWorkingEquipmentViewPage,
    gardenFlowersCreatePage,
    gardenFlowersUpdatePage,
    gardenFlowersViewPage,
    gardenGnomeViewPage,
    gardenLawnTablePage,
    gardenLawnViewPage,
    gardenRedFlowersUpdatePage,
    gardenRedFlowersTablePage,
    gardenRedFlowersViewPage,
    gardenWorkingEquipmentTablePage,
    gardenWorkingEquipmentViewPage,
    gardenInfoDaisiesViewPage,
    gardenInfoDelicateFlowersViewPage,
    gardenInfoEquipmentTablePage,
    gardenInfoEquipmentViewPage,
    gardenInfoExtraGnomeTablePage,
    gardenInfoExtraGnomeViewPage,
    gardenInfoFirstWorkingEquipmentTablePage,
    gardenInfoFirstWorkingEquipmentViewPage,
    gardenInfoFlowersViewPage,
    gardenInfoGnomeViewPage,
    gardenInfoLawnViewPage,
    gardenInfoOneDaisyTablePage,
    gardenInfoOneDaisyViewPage,
    gardenInfoRedFlowersViewPage,
    gardenInfoWelcomeFlowerViewPage,
    gardenInfoWorkingEquipmentViewPage,
    gardenPlanAllFlowersViewPage,
    gardenPlanAnyGnomeViewPage,
    gardenPlanFlowersViewPage,
    gardenPlanGnomeViewPage,
    gardenerInfoCreateGardenOperationInputPage,
    gardenerInfoGrowFlowersOperationInputPage,
    gardenerInfoMownTheLawnOperationInputPage,
    gardenerInfoPickFlowersOperationInputPage,
    gardenerInfoPickFlowersOperationOutputPage,
    lawnExtraGnomeTablePage,
    lawnExtraGnomeViewPage,
    lawnFlowersCreatePage,
    lawnFlowersUpdatePage,
    lawnFlowersViewPage,
    lawnGnomeViewPage,
    lawnNeighboursTablePage,
    lawnNeighboursViewPage,
    lawnRedFlowersUpdatePage,
    lawnRedFlowersTablePage,
    lawnRedFlowersViewPage,
    testOperationParametersActorSettingsPage,
    testOperationParametersActorErrorPage,
    testOperationParametersActorBlankPage,
  };
}

class Router extends RouterBase {
  @override
  List<RouteDef> get routes => _routes;
  final _routes = <RouteDef>[
    RouteDef(Routes.actorFloristsTablePage, page: ActorFloristsTablePage, guards: [AuthGuard]),
    RouteDef(Routes._actorFloristsViewPage, page: ActorFloristsViewPage, guards: [AuthGuard]),
    RouteDef(Routes.actorGardenersTablePage, page: ActorGardenersTablePage, guards: [AuthGuard]),
    RouteDef(Routes._actorGardenersViewPage, page: ActorGardenersViewPage, guards: [AuthGuard]),
    RouteDef(Routes.actorGardensTablePage, page: ActorGardensTablePage, guards: [AuthGuard]),
    RouteDef(Routes._actorGardensViewPage, page: ActorGardensViewPage, guards: [AuthGuard]),
    RouteDef(Routes.actorDashboardPage, page: ActorDashboardPage, guards: [AuthGuard]),
    RouteDef(Routes.actorFloristsCreatePage, page: ActorFloristsCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorFloristsUpdatePage, page: ActorFloristsUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorGardenersCreatePage, page: ActorGardenersCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorGardenersUpdatePage, page: ActorGardenersUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorGardensCreatePage, page: ActorGardensCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorGardensUpdatePage, page: ActorGardensUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.bouquetDecorationViewPage, page: BouquetDecorationViewPage, guards: [AuthGuard]),
    RouteDef(Routes.bouquetFlowersCreatePage, page: BouquetFlowersCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.bouquetFlowersUpdatePage, page: BouquetFlowersUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.bouquetFlowersViewPage, page: BouquetFlowersViewPage, guards: [AuthGuard]),
    RouteDef(Routes.bouquetOriginTablePage, page: BouquetOriginTablePage, guards: [AuthGuard]),
    RouteDef(Routes.bouquetOriginViewPage, page: BouquetOriginViewPage, guards: [AuthGuard]),
    RouteDef(Routes.bouquetRedFlowersUpdatePage, page: BouquetRedFlowersUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.bouquetRedFlowersTablePage, page: BouquetRedFlowersTablePage, guards: [AuthGuard]),
    RouteDef(Routes.bouquetRedFlowersViewPage, page: BouquetRedFlowersViewPage, guards: [AuthGuard]),
    RouteDef(Routes.bouquetPlanFlowersViewPage, page: BouquetPlanFlowersViewPage, guards: [AuthGuard]),
    RouteDef(Routes.bouquetPlanRosesViewPage, page: BouquetPlanRosesViewPage, guards: [AuthGuard]),
    RouteDef(Routes.floristInfoCreateBouquetOperationOutputPage, page: FloristInfoCreateBouquetOperationOutputPage, guards: [AuthGuard]),
    RouteDef(Routes.floristInfoCreateBouquetPlanOperationOutputPage, page: FloristInfoCreateBouquetPlanOperationOutputPage, guards: [AuthGuard]),
    RouteDef(Routes.floristInfoDecorateGardenOperationOutputPage, page: FloristInfoDecorateGardenOperationOutputPage, guards: [AuthGuard]),
    RouteDef(Routes.flowerGardenEquipmentViewPage, page: FlowerGardenEquipmentViewPage, guards: [AuthGuard]),
    RouteDef(Routes.flowerGardenExtraGnomeViewPage, page: FlowerGardenExtraGnomeViewPage, guards: [AuthGuard]),
    RouteDef(Routes.flowerGardenFlowersViewPage, page: FlowerGardenFlowersViewPage, guards: [AuthGuard]),
    RouteDef(Routes.flowerGardenGnomeViewPage, page: FlowerGardenGnomeViewPage, guards: [AuthGuard]),
    RouteDef(Routes.flowerGardenLawnViewPage, page: FlowerGardenLawnViewPage, guards: [AuthGuard]),
    RouteDef(Routes.flowerGardenRedFlowersViewPage, page: FlowerGardenRedFlowersViewPage, guards: [AuthGuard]),
    RouteDef(Routes.gardenEquipmentTablePage, page: GardenEquipmentTablePage, guards: [AuthGuard]),
    RouteDef(Routes.gardenEquipmentViewPage, page: GardenEquipmentViewPage, guards: [AuthGuard]),
    RouteDef(Routes.gardenExtraGnomeTablePage, page: GardenExtraGnomeTablePage, guards: [AuthGuard]),
    RouteDef(Routes.gardenExtraGnomeViewPage, page: GardenExtraGnomeViewPage, guards: [AuthGuard]),
    RouteDef(Routes.gardenFirstWorkingEquipmentTablePage, page: GardenFirstWorkingEquipmentTablePage, guards: [AuthGuard]),
    RouteDef(Routes.gardenFirstWorkingEquipmentViewPage, page: GardenFirstWorkingEquipmentViewPage, guards: [AuthGuard]),
    RouteDef(Routes.gardenFlowersCreatePage, page: GardenFlowersCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.gardenFlowersUpdatePage, page: GardenFlowersUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.gardenFlowersViewPage, page: GardenFlowersViewPage, guards: [AuthGuard]),
    RouteDef(Routes.gardenGnomeViewPage, page: GardenGnomeViewPage, guards: [AuthGuard]),
    RouteDef(Routes.gardenLawnTablePage, page: GardenLawnTablePage, guards: [AuthGuard]),
    RouteDef(Routes.gardenLawnViewPage, page: GardenLawnViewPage, guards: [AuthGuard]),
    RouteDef(Routes.gardenRedFlowersUpdatePage, page: GardenRedFlowersUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.gardenRedFlowersTablePage, page: GardenRedFlowersTablePage, guards: [AuthGuard]),
    RouteDef(Routes.gardenRedFlowersViewPage, page: GardenRedFlowersViewPage, guards: [AuthGuard]),
    RouteDef(Routes.gardenWorkingEquipmentTablePage, page: GardenWorkingEquipmentTablePage, guards: [AuthGuard]),
    RouteDef(Routes.gardenWorkingEquipmentViewPage, page: GardenWorkingEquipmentViewPage, guards: [AuthGuard]),
    RouteDef(Routes.gardenInfoDaisiesViewPage, page: GardenInfoDaisiesViewPage, guards: [AuthGuard]),
    RouteDef(Routes.gardenInfoDelicateFlowersViewPage, page: GardenInfoDelicateFlowersViewPage, guards: [AuthGuard]),
    RouteDef(Routes.gardenInfoEquipmentTablePage, page: GardenInfoEquipmentTablePage, guards: [AuthGuard]),
    RouteDef(Routes.gardenInfoEquipmentViewPage, page: GardenInfoEquipmentViewPage, guards: [AuthGuard]),
    RouteDef(Routes.gardenInfoExtraGnomeTablePage, page: GardenInfoExtraGnomeTablePage, guards: [AuthGuard]),
    RouteDef(Routes.gardenInfoExtraGnomeViewPage, page: GardenInfoExtraGnomeViewPage, guards: [AuthGuard]),
    RouteDef(Routes.gardenInfoFirstWorkingEquipmentTablePage, page: GardenInfoFirstWorkingEquipmentTablePage, guards: [AuthGuard]),
    RouteDef(Routes.gardenInfoFirstWorkingEquipmentViewPage, page: GardenInfoFirstWorkingEquipmentViewPage, guards: [AuthGuard]),
    RouteDef(Routes.gardenInfoFlowersViewPage, page: GardenInfoFlowersViewPage, guards: [AuthGuard]),
    RouteDef(Routes.gardenInfoGnomeViewPage, page: GardenInfoGnomeViewPage, guards: [AuthGuard]),
    RouteDef(Routes.gardenInfoLawnViewPage, page: GardenInfoLawnViewPage, guards: [AuthGuard]),
    RouteDef(Routes.gardenInfoOneDaisyTablePage, page: GardenInfoOneDaisyTablePage, guards: [AuthGuard]),
    RouteDef(Routes.gardenInfoOneDaisyViewPage, page: GardenInfoOneDaisyViewPage, guards: [AuthGuard]),
    RouteDef(Routes.gardenInfoRedFlowersViewPage, page: GardenInfoRedFlowersViewPage, guards: [AuthGuard]),
    RouteDef(Routes.gardenInfoWelcomeFlowerViewPage, page: GardenInfoWelcomeFlowerViewPage, guards: [AuthGuard]),
    RouteDef(Routes.gardenInfoWorkingEquipmentViewPage, page: GardenInfoWorkingEquipmentViewPage, guards: [AuthGuard]),
    RouteDef(Routes.gardenPlanAllFlowersViewPage, page: GardenPlanAllFlowersViewPage, guards: [AuthGuard]),
    RouteDef(Routes.gardenPlanAnyGnomeViewPage, page: GardenPlanAnyGnomeViewPage, guards: [AuthGuard]),
    RouteDef(Routes.gardenPlanFlowersViewPage, page: GardenPlanFlowersViewPage, guards: [AuthGuard]),
    RouteDef(Routes.gardenPlanGnomeViewPage, page: GardenPlanGnomeViewPage, guards: [AuthGuard]),
    RouteDef(Routes.gardenerInfoCreateGardenOperationInputPage, page: GardenerInfoCreateGardenOperationInputPage, guards: [AuthGuard]),
    RouteDef(Routes.gardenerInfoGrowFlowersOperationInputPage, page: GardenerInfoGrowFlowersOperationInputPage, guards: [AuthGuard]),
    RouteDef(Routes.gardenerInfoMownTheLawnOperationInputPage, page: GardenerInfoMownTheLawnOperationInputPage, guards: [AuthGuard]),
    RouteDef(Routes.gardenerInfoPickFlowersOperationInputPage, page: GardenerInfoPickFlowersOperationInputPage, guards: [AuthGuard]),
    RouteDef(Routes.gardenerInfoPickFlowersOperationOutputPage, page: GardenerInfoPickFlowersOperationOutputPage, guards: [AuthGuard]),
    RouteDef(Routes.lawnExtraGnomeTablePage, page: LawnExtraGnomeTablePage, guards: [AuthGuard]),
    RouteDef(Routes.lawnExtraGnomeViewPage, page: LawnExtraGnomeViewPage, guards: [AuthGuard]),
    RouteDef(Routes.lawnFlowersCreatePage, page: LawnFlowersCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.lawnFlowersUpdatePage, page: LawnFlowersUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.lawnFlowersViewPage, page: LawnFlowersViewPage, guards: [AuthGuard]),
    RouteDef(Routes.lawnGnomeViewPage, page: LawnGnomeViewPage, guards: [AuthGuard]),
    RouteDef(Routes.lawnNeighboursTablePage, page: LawnNeighboursTablePage, guards: [AuthGuard]),
    RouteDef(Routes.lawnNeighboursViewPage, page: LawnNeighboursViewPage, guards: [AuthGuard]),
    RouteDef(Routes.lawnRedFlowersUpdatePage, page: LawnRedFlowersUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.lawnRedFlowersTablePage, page: LawnRedFlowersTablePage, guards: [AuthGuard]),
    RouteDef(Routes.lawnRedFlowersViewPage, page: LawnRedFlowersViewPage, guards: [AuthGuard]),
    RouteDef(Routes.testOperationParametersActorSettingsPage, page: TestOperationParametersActorSettingsPage),
    RouteDef(Routes.testOperationParametersActorErrorPage, page: TestOperationParametersActorErrorPage),
    RouteDef(Routes.testOperationParametersActorBlankPage, page: TestOperationParametersActorBlankPage),
  ];
  @override
  Map<Type, AutoRouteFactory> get pagesMap => _pagesMap;
  final _pagesMap = <Type, AutoRouteFactory>{
    ActorFloristsTablePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorFloristsTablePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorFloristsViewPage: (data) {
      final args = data.getArgs<ActorFloristsViewPageArguments>(
        orElse: () => ActorFloristsViewPageArguments(),
      );
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorFloristsViewPage(
          key: args.key,
          idParam: data.pathParams['id'].stringValue,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorGardenersTablePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorGardenersTablePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorGardenersViewPage: (data) {
      final args = data.getArgs<ActorGardenersViewPageArguments>(
        orElse: () => ActorGardenersViewPageArguments(),
      );
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorGardenersViewPage(
          key: args.key,
          idParam: data.pathParams['id'].stringValue,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorGardensTablePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorGardensTablePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorGardensViewPage: (data) {
      final args = data.getArgs<ActorGardensViewPageArguments>(
        orElse: () => ActorGardensViewPageArguments(),
      );
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorGardensViewPage(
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
    ActorFloristsCreatePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => const ActorFloristsCreatePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorFloristsUpdatePage: (data) {
      final args = data.getArgs<ActorFloristsUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorFloristsUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorGardenersCreatePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => const ActorGardenersCreatePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorGardenersUpdatePage: (data) {
      final args = data.getArgs<ActorGardenersUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorGardenersUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorGardensCreatePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => const ActorGardensCreatePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorGardensUpdatePage: (data) {
      final args = data.getArgs<ActorGardensUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorGardensUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    BouquetDecorationViewPage: (data) {
      final args = data.getArgs<BouquetDecorationViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => BouquetDecorationViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    BouquetFlowersCreatePage: (data) {
      final args = data.getArgs<BouquetFlowersCreatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => BouquetFlowersCreatePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    BouquetFlowersUpdatePage: (data) {
      final args = data.getArgs<BouquetFlowersUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => BouquetFlowersUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    BouquetFlowersViewPage: (data) {
      final args = data.getArgs<BouquetFlowersViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => BouquetFlowersViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    BouquetOriginTablePage: (data) {
      final args = data.getArgs<BouquetOriginTablePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => BouquetOriginTablePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    BouquetOriginViewPage: (data) {
      final args = data.getArgs<BouquetOriginViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => BouquetOriginViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    BouquetRedFlowersUpdatePage: (data) {
      final args = data.getArgs<BouquetRedFlowersUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => BouquetRedFlowersUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    BouquetRedFlowersTablePage: (data) {
      final args = data.getArgs<BouquetRedFlowersTablePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => BouquetRedFlowersTablePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    BouquetRedFlowersViewPage: (data) {
      final args = data.getArgs<BouquetRedFlowersViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => BouquetRedFlowersViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    BouquetPlanFlowersViewPage: (data) {
      final args = data.getArgs<BouquetPlanFlowersViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => BouquetPlanFlowersViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    BouquetPlanRosesViewPage: (data) {
      final args = data.getArgs<BouquetPlanRosesViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => BouquetPlanRosesViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    FloristInfoCreateBouquetOperationOutputPage: (data) {
      final args = data.getArgs<FloristInfoCreateBouquetOperationOutputPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => FloristInfoCreateBouquetOperationOutputPage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    FloristInfoCreateBouquetPlanOperationOutputPage: (data) {
      final args = data.getArgs<FloristInfoCreateBouquetPlanOperationOutputPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => FloristInfoCreateBouquetPlanOperationOutputPage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    FloristInfoDecorateGardenOperationOutputPage: (data) {
      final args = data.getArgs<FloristInfoDecorateGardenOperationOutputPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => FloristInfoDecorateGardenOperationOutputPage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    FlowerGardenEquipmentViewPage: (data) {
      final args = data.getArgs<FlowerGardenEquipmentViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => FlowerGardenEquipmentViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    FlowerGardenExtraGnomeViewPage: (data) {
      final args = data.getArgs<FlowerGardenExtraGnomeViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => FlowerGardenExtraGnomeViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    FlowerGardenFlowersViewPage: (data) {
      final args = data.getArgs<FlowerGardenFlowersViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => FlowerGardenFlowersViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    FlowerGardenGnomeViewPage: (data) {
      final args = data.getArgs<FlowerGardenGnomeViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => FlowerGardenGnomeViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    FlowerGardenLawnViewPage: (data) {
      final args = data.getArgs<FlowerGardenLawnViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => FlowerGardenLawnViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    FlowerGardenRedFlowersViewPage: (data) {
      final args = data.getArgs<FlowerGardenRedFlowersViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => FlowerGardenRedFlowersViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenEquipmentTablePage: (data) {
      final args = data.getArgs<GardenEquipmentTablePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenEquipmentTablePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenEquipmentViewPage: (data) {
      final args = data.getArgs<GardenEquipmentViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenEquipmentViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenExtraGnomeTablePage: (data) {
      final args = data.getArgs<GardenExtraGnomeTablePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenExtraGnomeTablePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenExtraGnomeViewPage: (data) {
      final args = data.getArgs<GardenExtraGnomeViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenExtraGnomeViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenFirstWorkingEquipmentTablePage: (data) {
      final args = data.getArgs<GardenFirstWorkingEquipmentTablePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenFirstWorkingEquipmentTablePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenFirstWorkingEquipmentViewPage: (data) {
      final args = data.getArgs<GardenFirstWorkingEquipmentViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenFirstWorkingEquipmentViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenFlowersCreatePage: (data) {
      final args = data.getArgs<GardenFlowersCreatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenFlowersCreatePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenFlowersUpdatePage: (data) {
      final args = data.getArgs<GardenFlowersUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenFlowersUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenFlowersViewPage: (data) {
      final args = data.getArgs<GardenFlowersViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenFlowersViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenGnomeViewPage: (data) {
      final args = data.getArgs<GardenGnomeViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenGnomeViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenLawnTablePage: (data) {
      final args = data.getArgs<GardenLawnTablePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenLawnTablePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenLawnViewPage: (data) {
      final args = data.getArgs<GardenLawnViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenLawnViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenRedFlowersUpdatePage: (data) {
      final args = data.getArgs<GardenRedFlowersUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenRedFlowersUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenRedFlowersTablePage: (data) {
      final args = data.getArgs<GardenRedFlowersTablePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenRedFlowersTablePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenRedFlowersViewPage: (data) {
      final args = data.getArgs<GardenRedFlowersViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenRedFlowersViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenWorkingEquipmentTablePage: (data) {
      final args = data.getArgs<GardenWorkingEquipmentTablePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenWorkingEquipmentTablePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenWorkingEquipmentViewPage: (data) {
      final args = data.getArgs<GardenWorkingEquipmentViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenWorkingEquipmentViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenInfoDaisiesViewPage: (data) {
      final args = data.getArgs<GardenInfoDaisiesViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenInfoDaisiesViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenInfoDelicateFlowersViewPage: (data) {
      final args = data.getArgs<GardenInfoDelicateFlowersViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenInfoDelicateFlowersViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenInfoEquipmentTablePage: (data) {
      final args = data.getArgs<GardenInfoEquipmentTablePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenInfoEquipmentTablePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenInfoEquipmentViewPage: (data) {
      final args = data.getArgs<GardenInfoEquipmentViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenInfoEquipmentViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenInfoExtraGnomeTablePage: (data) {
      final args = data.getArgs<GardenInfoExtraGnomeTablePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenInfoExtraGnomeTablePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenInfoExtraGnomeViewPage: (data) {
      final args = data.getArgs<GardenInfoExtraGnomeViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenInfoExtraGnomeViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenInfoFirstWorkingEquipmentTablePage: (data) {
      final args = data.getArgs<GardenInfoFirstWorkingEquipmentTablePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenInfoFirstWorkingEquipmentTablePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenInfoFirstWorkingEquipmentViewPage: (data) {
      final args = data.getArgs<GardenInfoFirstWorkingEquipmentViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenInfoFirstWorkingEquipmentViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenInfoFlowersViewPage: (data) {
      final args = data.getArgs<GardenInfoFlowersViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenInfoFlowersViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenInfoGnomeViewPage: (data) {
      final args = data.getArgs<GardenInfoGnomeViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenInfoGnomeViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenInfoLawnViewPage: (data) {
      final args = data.getArgs<GardenInfoLawnViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenInfoLawnViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenInfoOneDaisyTablePage: (data) {
      final args = data.getArgs<GardenInfoOneDaisyTablePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenInfoOneDaisyTablePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenInfoOneDaisyViewPage: (data) {
      final args = data.getArgs<GardenInfoOneDaisyViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenInfoOneDaisyViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenInfoRedFlowersViewPage: (data) {
      final args = data.getArgs<GardenInfoRedFlowersViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenInfoRedFlowersViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenInfoWelcomeFlowerViewPage: (data) {
      final args = data.getArgs<GardenInfoWelcomeFlowerViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenInfoWelcomeFlowerViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenInfoWorkingEquipmentViewPage: (data) {
      final args = data.getArgs<GardenInfoWorkingEquipmentViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenInfoWorkingEquipmentViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenPlanAllFlowersViewPage: (data) {
      final args = data.getArgs<GardenPlanAllFlowersViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenPlanAllFlowersViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenPlanAnyGnomeViewPage: (data) {
      final args = data.getArgs<GardenPlanAnyGnomeViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenPlanAnyGnomeViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenPlanFlowersViewPage: (data) {
      final args = data.getArgs<GardenPlanFlowersViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenPlanFlowersViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenPlanGnomeViewPage: (data) {
      final args = data.getArgs<GardenPlanGnomeViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenPlanGnomeViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenerInfoCreateGardenOperationInputPage: (data) {
      final args = data.getArgs<GardenerInfoCreateGardenOperationInputPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenerInfoCreateGardenOperationInputPage(
          key: args.key,
          operationCall: args.operationCall,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenerInfoGrowFlowersOperationInputPage: (data) {
      final args = data.getArgs<GardenerInfoGrowFlowersOperationInputPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenerInfoGrowFlowersOperationInputPage(
          key: args.key,
          operationCall: args.operationCall,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenerInfoMownTheLawnOperationInputPage: (data) {
      final args = data.getArgs<GardenerInfoMownTheLawnOperationInputPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenerInfoMownTheLawnOperationInputPage(
          key: args.key,
          operationCall: args.operationCall,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenerInfoPickFlowersOperationInputPage: (data) {
      final args = data.getArgs<GardenerInfoPickFlowersOperationInputPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenerInfoPickFlowersOperationInputPage(
          key: args.key,
          operationCall: args.operationCall,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    GardenerInfoPickFlowersOperationOutputPage: (data) {
      final args = data.getArgs<GardenerInfoPickFlowersOperationOutputPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => GardenerInfoPickFlowersOperationOutputPage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    LawnExtraGnomeTablePage: (data) {
      final args = data.getArgs<LawnExtraGnomeTablePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => LawnExtraGnomeTablePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    LawnExtraGnomeViewPage: (data) {
      final args = data.getArgs<LawnExtraGnomeViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => LawnExtraGnomeViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    LawnFlowersCreatePage: (data) {
      final args = data.getArgs<LawnFlowersCreatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => LawnFlowersCreatePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    LawnFlowersUpdatePage: (data) {
      final args = data.getArgs<LawnFlowersUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => LawnFlowersUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    LawnFlowersViewPage: (data) {
      final args = data.getArgs<LawnFlowersViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => LawnFlowersViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    LawnGnomeViewPage: (data) {
      final args = data.getArgs<LawnGnomeViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => LawnGnomeViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    LawnNeighboursTablePage: (data) {
      final args = data.getArgs<LawnNeighboursTablePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => LawnNeighboursTablePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    LawnNeighboursViewPage: (data) {
      final args = data.getArgs<LawnNeighboursViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => LawnNeighboursViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    LawnRedFlowersUpdatePage: (data) {
      final args = data.getArgs<LawnRedFlowersUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => LawnRedFlowersUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    LawnRedFlowersTablePage: (data) {
      final args = data.getArgs<LawnRedFlowersTablePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => LawnRedFlowersTablePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    LawnRedFlowersViewPage: (data) {
      final args = data.getArgs<LawnRedFlowersViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => LawnRedFlowersViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestOperationParametersActorSettingsPage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestOperationParametersActorSettingsPage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestOperationParametersActorErrorPage: (data) {
      final args = data.getArgs<TestOperationParametersActorErrorPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestOperationParametersActorErrorPage(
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
    TestOperationParametersActorBlankPage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestOperationParametersActorBlankPage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
  };
}

/// ************************************************************************
/// Arguments holder classes
/// *************************************************************************

/// ActorFloristsViewPage arguments holder class
class ActorFloristsViewPageArguments {
  final Key key;
  ActorFloristsViewPageArguments({this.key});
}

/// ActorGardenersViewPage arguments holder class
class ActorGardenersViewPageArguments {
  final Key key;
  ActorGardenersViewPageArguments({this.key});
}

/// ActorGardensViewPage arguments holder class
class ActorGardensViewPageArguments {
  final Key key;
  ActorGardensViewPageArguments({this.key});
}

/// ActorFloristsUpdatePage arguments holder class
class ActorFloristsUpdatePageArguments {
  final Key key;
  final FloristInfoStore targetStore;
  ActorFloristsUpdatePageArguments({this.key, @required this.targetStore});
}

/// ActorGardenersUpdatePage arguments holder class
class ActorGardenersUpdatePageArguments {
  final Key key;
  final GardenerInfoStore targetStore;
  ActorGardenersUpdatePageArguments({this.key, @required this.targetStore});
}

/// ActorGardensUpdatePage arguments holder class
class ActorGardensUpdatePageArguments {
  final Key key;
  final GardenInfoStore targetStore;
  ActorGardensUpdatePageArguments({this.key, @required this.targetStore});
}

/// BouquetDecorationViewPage arguments holder class
class BouquetDecorationViewPageArguments {
  final Key key;
  final DecorationStore targetStore;
  final BouquetStore ownerStore;
  BouquetDecorationViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// BouquetFlowersCreatePage arguments holder class
class BouquetFlowersCreatePageArguments {
  final Key key;
  final BouquetStore ownerStore;
  BouquetFlowersCreatePageArguments({this.key, @required this.ownerStore});
}

/// BouquetFlowersUpdatePage arguments holder class
class BouquetFlowersUpdatePageArguments {
  final Key key;
  final FlowerStore targetStore;
  BouquetFlowersUpdatePageArguments({this.key, @required this.targetStore});
}

/// BouquetFlowersViewPage arguments holder class
class BouquetFlowersViewPageArguments {
  final Key key;
  final FlowerStore targetStore;
  final BouquetStore ownerStore;
  BouquetFlowersViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// BouquetOriginTablePage arguments holder class
class BouquetOriginTablePageArguments {
  final Key key;
  final BouquetStore ownerStore;
  BouquetOriginTablePageArguments({this.key, @required this.ownerStore});
}

/// BouquetOriginViewPage arguments holder class
class BouquetOriginViewPageArguments {
  final Key key;
  final GardenStore targetStore;
  final BouquetStore ownerStore;
  BouquetOriginViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// BouquetRedFlowersUpdatePage arguments holder class
class BouquetRedFlowersUpdatePageArguments {
  final Key key;
  final FlowerStore targetStore;
  BouquetRedFlowersUpdatePageArguments({this.key, @required this.targetStore});
}

/// BouquetRedFlowersTablePage arguments holder class
class BouquetRedFlowersTablePageArguments {
  final Key key;
  final BouquetStore ownerStore;
  BouquetRedFlowersTablePageArguments({this.key, @required this.ownerStore});
}

/// BouquetRedFlowersViewPage arguments holder class
class BouquetRedFlowersViewPageArguments {
  final Key key;
  final FlowerStore targetStore;
  final BouquetStore ownerStore;
  BouquetRedFlowersViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// BouquetPlanFlowersViewPage arguments holder class
class BouquetPlanFlowersViewPageArguments {
  final Key key;
  final FlowerInfoStore targetStore;
  final BouquetPlanStore ownerStore;
  BouquetPlanFlowersViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// BouquetPlanRosesViewPage arguments holder class
class BouquetPlanRosesViewPageArguments {
  final Key key;
  final FlowerInfoStore targetStore;
  final BouquetPlanStore ownerStore;
  BouquetPlanRosesViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// FloristInfoCreateBouquetOperationOutputPage arguments holder class
class FloristInfoCreateBouquetOperationOutputPageArguments {
  final Key key;
  final BouquetStore targetStore;
  FloristInfoCreateBouquetOperationOutputPageArguments({this.key, @required this.targetStore});
}

/// FloristInfoCreateBouquetPlanOperationOutputPage arguments holder class
class FloristInfoCreateBouquetPlanOperationOutputPageArguments {
  final Key key;
  final BouquetPlanStore targetStore;
  FloristInfoCreateBouquetPlanOperationOutputPageArguments({this.key, @required this.targetStore});
}

/// FloristInfoDecorateGardenOperationOutputPage arguments holder class
class FloristInfoDecorateGardenOperationOutputPageArguments {
  final Key key;
  final FlowerGardenStore targetStore;
  FloristInfoDecorateGardenOperationOutputPageArguments({this.key, @required this.targetStore});
}

/// FlowerGardenEquipmentViewPage arguments holder class
class FlowerGardenEquipmentViewPageArguments {
  final Key key;
  final EquipmentStore targetStore;
  final FlowerGardenStore ownerStore;
  FlowerGardenEquipmentViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// FlowerGardenExtraGnomeViewPage arguments holder class
class FlowerGardenExtraGnomeViewPageArguments {
  final Key key;
  final GnomeStore targetStore;
  final FlowerGardenStore ownerStore;
  FlowerGardenExtraGnomeViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// FlowerGardenFlowersViewPage arguments holder class
class FlowerGardenFlowersViewPageArguments {
  final Key key;
  final FlowerInfoStore targetStore;
  final FlowerGardenStore ownerStore;
  FlowerGardenFlowersViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// FlowerGardenGnomeViewPage arguments holder class
class FlowerGardenGnomeViewPageArguments {
  final Key key;
  final GnomeStore targetStore;
  final FlowerGardenStore ownerStore;
  FlowerGardenGnomeViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// FlowerGardenLawnViewPage arguments holder class
class FlowerGardenLawnViewPageArguments {
  final Key key;
  final LawnStore targetStore;
  final FlowerGardenStore ownerStore;
  FlowerGardenLawnViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// FlowerGardenRedFlowersViewPage arguments holder class
class FlowerGardenRedFlowersViewPageArguments {
  final Key key;
  final FlowerInfoStore targetStore;
  final FlowerGardenStore ownerStore;
  FlowerGardenRedFlowersViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// GardenEquipmentTablePage arguments holder class
class GardenEquipmentTablePageArguments {
  final Key key;
  final GardenStore ownerStore;
  GardenEquipmentTablePageArguments({this.key, @required this.ownerStore});
}

/// GardenEquipmentViewPage arguments holder class
class GardenEquipmentViewPageArguments {
  final Key key;
  final EquipmentStore targetStore;
  final GardenStore ownerStore;
  GardenEquipmentViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// GardenExtraGnomeTablePage arguments holder class
class GardenExtraGnomeTablePageArguments {
  final Key key;
  final GardenStore ownerStore;
  GardenExtraGnomeTablePageArguments({this.key, @required this.ownerStore});
}

/// GardenExtraGnomeViewPage arguments holder class
class GardenExtraGnomeViewPageArguments {
  final Key key;
  final GnomeStore targetStore;
  final GardenStore ownerStore;
  GardenExtraGnomeViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// GardenFirstWorkingEquipmentTablePage arguments holder class
class GardenFirstWorkingEquipmentTablePageArguments {
  final Key key;
  final GardenStore ownerStore;
  GardenFirstWorkingEquipmentTablePageArguments({this.key, @required this.ownerStore});
}

/// GardenFirstWorkingEquipmentViewPage arguments holder class
class GardenFirstWorkingEquipmentViewPageArguments {
  final Key key;
  final EquipmentStore targetStore;
  final GardenStore ownerStore;
  GardenFirstWorkingEquipmentViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// GardenFlowersCreatePage arguments holder class
class GardenFlowersCreatePageArguments {
  final Key key;
  final GardenStore ownerStore;
  GardenFlowersCreatePageArguments({this.key, @required this.ownerStore});
}

/// GardenFlowersUpdatePage arguments holder class
class GardenFlowersUpdatePageArguments {
  final Key key;
  final FlowerStore targetStore;
  GardenFlowersUpdatePageArguments({this.key, @required this.targetStore});
}

/// GardenFlowersViewPage arguments holder class
class GardenFlowersViewPageArguments {
  final Key key;
  final FlowerStore targetStore;
  final GardenStore ownerStore;
  GardenFlowersViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// GardenGnomeViewPage arguments holder class
class GardenGnomeViewPageArguments {
  final Key key;
  final GnomeStore targetStore;
  final GardenStore ownerStore;
  GardenGnomeViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// GardenLawnTablePage arguments holder class
class GardenLawnTablePageArguments {
  final Key key;
  final GardenStore ownerStore;
  GardenLawnTablePageArguments({this.key, @required this.ownerStore});
}

/// GardenLawnViewPage arguments holder class
class GardenLawnViewPageArguments {
  final Key key;
  final LawnStore targetStore;
  final GardenStore ownerStore;
  GardenLawnViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// GardenRedFlowersUpdatePage arguments holder class
class GardenRedFlowersUpdatePageArguments {
  final Key key;
  final FlowerStore targetStore;
  GardenRedFlowersUpdatePageArguments({this.key, @required this.targetStore});
}

/// GardenRedFlowersTablePage arguments holder class
class GardenRedFlowersTablePageArguments {
  final Key key;
  final GardenStore ownerStore;
  GardenRedFlowersTablePageArguments({this.key, @required this.ownerStore});
}

/// GardenRedFlowersViewPage arguments holder class
class GardenRedFlowersViewPageArguments {
  final Key key;
  final FlowerStore targetStore;
  final GardenStore ownerStore;
  GardenRedFlowersViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// GardenWorkingEquipmentTablePage arguments holder class
class GardenWorkingEquipmentTablePageArguments {
  final Key key;
  final GardenStore ownerStore;
  GardenWorkingEquipmentTablePageArguments({this.key, @required this.ownerStore});
}

/// GardenWorkingEquipmentViewPage arguments holder class
class GardenWorkingEquipmentViewPageArguments {
  final Key key;
  final EquipmentStore targetStore;
  final GardenStore ownerStore;
  GardenWorkingEquipmentViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// GardenInfoDaisiesViewPage arguments holder class
class GardenInfoDaisiesViewPageArguments {
  final Key key;
  final FlowerInfoStore targetStore;
  final GardenInfoStore ownerStore;
  GardenInfoDaisiesViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// GardenInfoDelicateFlowersViewPage arguments holder class
class GardenInfoDelicateFlowersViewPageArguments {
  final Key key;
  final FlowerInfoStore targetStore;
  final GardenInfoStore ownerStore;
  GardenInfoDelicateFlowersViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// GardenInfoEquipmentTablePage arguments holder class
class GardenInfoEquipmentTablePageArguments {
  final Key key;
  final GardenInfoStore ownerStore;
  GardenInfoEquipmentTablePageArguments({this.key, @required this.ownerStore});
}

/// GardenInfoEquipmentViewPage arguments holder class
class GardenInfoEquipmentViewPageArguments {
  final Key key;
  final EquipmentStore targetStore;
  final GardenInfoStore ownerStore;
  GardenInfoEquipmentViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// GardenInfoExtraGnomeTablePage arguments holder class
class GardenInfoExtraGnomeTablePageArguments {
  final Key key;
  final GardenInfoStore ownerStore;
  GardenInfoExtraGnomeTablePageArguments({this.key, @required this.ownerStore});
}

/// GardenInfoExtraGnomeViewPage arguments holder class
class GardenInfoExtraGnomeViewPageArguments {
  final Key key;
  final GnomeInfoStore targetStore;
  final GardenInfoStore ownerStore;
  GardenInfoExtraGnomeViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// GardenInfoFirstWorkingEquipmentTablePage arguments holder class
class GardenInfoFirstWorkingEquipmentTablePageArguments {
  final Key key;
  final GardenInfoStore ownerStore;
  GardenInfoFirstWorkingEquipmentTablePageArguments({this.key, @required this.ownerStore});
}

/// GardenInfoFirstWorkingEquipmentViewPage arguments holder class
class GardenInfoFirstWorkingEquipmentViewPageArguments {
  final Key key;
  final EquipmentStore targetStore;
  final GardenInfoStore ownerStore;
  GardenInfoFirstWorkingEquipmentViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// GardenInfoFlowersViewPage arguments holder class
class GardenInfoFlowersViewPageArguments {
  final Key key;
  final FlowerInfoStore targetStore;
  final GardenInfoStore ownerStore;
  GardenInfoFlowersViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// GardenInfoGnomeViewPage arguments holder class
class GardenInfoGnomeViewPageArguments {
  final Key key;
  final GnomeInfoStore targetStore;
  final GardenInfoStore ownerStore;
  GardenInfoGnomeViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// GardenInfoLawnViewPage arguments holder class
class GardenInfoLawnViewPageArguments {
  final Key key;
  final LawnStore targetStore;
  final GardenInfoStore ownerStore;
  GardenInfoLawnViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// GardenInfoOneDaisyTablePage arguments holder class
class GardenInfoOneDaisyTablePageArguments {
  final Key key;
  final GardenInfoStore ownerStore;
  GardenInfoOneDaisyTablePageArguments({this.key, @required this.ownerStore});
}

/// GardenInfoOneDaisyViewPage arguments holder class
class GardenInfoOneDaisyViewPageArguments {
  final Key key;
  final FlowerInfoStore targetStore;
  final GardenInfoStore ownerStore;
  GardenInfoOneDaisyViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// GardenInfoRedFlowersViewPage arguments holder class
class GardenInfoRedFlowersViewPageArguments {
  final Key key;
  final FlowerInfoStore targetStore;
  final GardenInfoStore ownerStore;
  GardenInfoRedFlowersViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// GardenInfoWelcomeFlowerViewPage arguments holder class
class GardenInfoWelcomeFlowerViewPageArguments {
  final Key key;
  final FlowerInfoStore targetStore;
  final GardenInfoStore ownerStore;
  GardenInfoWelcomeFlowerViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// GardenInfoWorkingEquipmentViewPage arguments holder class
class GardenInfoWorkingEquipmentViewPageArguments {
  final Key key;
  final EquipmentStore targetStore;
  final GardenInfoStore ownerStore;
  GardenInfoWorkingEquipmentViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// GardenPlanAllFlowersViewPage arguments holder class
class GardenPlanAllFlowersViewPageArguments {
  final Key key;
  final FlowerInfoStore targetStore;
  final GardenPlanStore ownerStore;
  GardenPlanAllFlowersViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// GardenPlanAnyGnomeViewPage arguments holder class
class GardenPlanAnyGnomeViewPageArguments {
  final Key key;
  final GnomeInfoStore targetStore;
  final GardenPlanStore ownerStore;
  GardenPlanAnyGnomeViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// GardenPlanFlowersViewPage arguments holder class
class GardenPlanFlowersViewPageArguments {
  final Key key;
  final FlowerInfoStore targetStore;
  final GardenPlanStore ownerStore;
  GardenPlanFlowersViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// GardenPlanGnomeViewPage arguments holder class
class GardenPlanGnomeViewPageArguments {
  final Key key;
  final GnomeInfoStore targetStore;
  final GardenPlanStore ownerStore;
  GardenPlanGnomeViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// GardenerInfoCreateGardenOperationInputPage arguments holder class
class GardenerInfoCreateGardenOperationInputPageArguments {
  final Key key;
  final Function operationCall;
  GardenerInfoCreateGardenOperationInputPageArguments({this.key, @required this.operationCall});
}

/// GardenerInfoGrowFlowersOperationInputPage arguments holder class
class GardenerInfoGrowFlowersOperationInputPageArguments {
  final Key key;
  final Function operationCall;
  GardenerInfoGrowFlowersOperationInputPageArguments({this.key, @required this.operationCall});
}

/// GardenerInfoMownTheLawnOperationInputPage arguments holder class
class GardenerInfoMownTheLawnOperationInputPageArguments {
  final Key key;
  final Function operationCall;
  GardenerInfoMownTheLawnOperationInputPageArguments({this.key, @required this.operationCall});
}

/// GardenerInfoPickFlowersOperationInputPage arguments holder class
class GardenerInfoPickFlowersOperationInputPageArguments {
  final Key key;
  final Function operationCall;
  GardenerInfoPickFlowersOperationInputPageArguments({this.key, @required this.operationCall});
}

/// GardenerInfoPickFlowersOperationOutputPage arguments holder class
class GardenerInfoPickFlowersOperationOutputPageArguments {
  final Key key;
  final BouquetStore targetStore;
  GardenerInfoPickFlowersOperationOutputPageArguments({this.key, @required this.targetStore});
}

/// LawnExtraGnomeTablePage arguments holder class
class LawnExtraGnomeTablePageArguments {
  final Key key;
  final LawnStore ownerStore;
  LawnExtraGnomeTablePageArguments({this.key, @required this.ownerStore});
}

/// LawnExtraGnomeViewPage arguments holder class
class LawnExtraGnomeViewPageArguments {
  final Key key;
  final GnomeStore targetStore;
  final LawnStore ownerStore;
  LawnExtraGnomeViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// LawnFlowersCreatePage arguments holder class
class LawnFlowersCreatePageArguments {
  final Key key;
  final LawnStore ownerStore;
  LawnFlowersCreatePageArguments({this.key, @required this.ownerStore});
}

/// LawnFlowersUpdatePage arguments holder class
class LawnFlowersUpdatePageArguments {
  final Key key;
  final FlowerStore targetStore;
  LawnFlowersUpdatePageArguments({this.key, @required this.targetStore});
}

/// LawnFlowersViewPage arguments holder class
class LawnFlowersViewPageArguments {
  final Key key;
  final FlowerStore targetStore;
  final LawnStore ownerStore;
  LawnFlowersViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// LawnGnomeViewPage arguments holder class
class LawnGnomeViewPageArguments {
  final Key key;
  final GnomeStore targetStore;
  final LawnStore ownerStore;
  LawnGnomeViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// LawnNeighboursTablePage arguments holder class
class LawnNeighboursTablePageArguments {
  final Key key;
  final LawnStore ownerStore;
  LawnNeighboursTablePageArguments({this.key, @required this.ownerStore});
}

/// LawnNeighboursViewPage arguments holder class
class LawnNeighboursViewPageArguments {
  final Key key;
  final LawnStore targetStore;
  final LawnStore ownerStore;
  LawnNeighboursViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// LawnRedFlowersUpdatePage arguments holder class
class LawnRedFlowersUpdatePageArguments {
  final Key key;
  final FlowerStore targetStore;
  LawnRedFlowersUpdatePageArguments({this.key, @required this.targetStore});
}

/// LawnRedFlowersTablePage arguments holder class
class LawnRedFlowersTablePageArguments {
  final Key key;
  final LawnStore ownerStore;
  LawnRedFlowersTablePageArguments({this.key, @required this.ownerStore});
}

/// LawnRedFlowersViewPage arguments holder class
class LawnRedFlowersViewPageArguments {
  final Key key;
  final FlowerStore targetStore;
  final LawnStore ownerStore;
  LawnRedFlowersViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// TestOperationParametersActorErrorPage arguments holder class
class TestOperationParametersActorErrorPageArguments {
  final int errorCode;
  final String errorMessage;
  final String errorDescription;
  final String stackTrace;
  final Icon icon;
  final String title;
  TestOperationParametersActorErrorPageArguments({this.errorCode, @required this.errorMessage, this.errorDescription, this.stackTrace, this.icon, this.title});
}
