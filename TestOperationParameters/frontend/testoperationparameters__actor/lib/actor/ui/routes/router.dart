//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.layoutTypes.?[original]
// Path expression: 'lib/'+#path(#application.actor.name)+'/ui/routes/router.dart'
// Overwrite: true
// Template name: flutter/lib/ui/routes/router.dart.hbs
// Application: TestOperationParameters::Actor

import 'package:auto_route/auto_route.dart';
import 'package:auto_route/auto_route_annotations.dart';
import '../guards/auth_guard.dart';
import '../pages/package.dart';

const List<AutoRoute> bookmarkableRoutes = [
  CustomRoute(
    path: '/testoperationparameters-actor-florists-table',
    page: ActorFloristsTablePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-actor-florists-view/:id',
    page: ActorFloristsViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-actor-gardeners-table',
    page: ActorGardenersTablePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-actor-gardeners-view/:id',
    page: ActorGardenersViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-actor-gardens-table',
    page: ActorGardensTablePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-actor-gardens-view/:id',
    page: ActorGardensViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
];

const List<AutoRoute> otherRoutes = [
  CustomRoute(
    initial: true,
    path: '/',
    page: ActorDashboardPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-actor-florists-create',
    page: ActorFloristsCreatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-actor-florists-edit',
    page: ActorFloristsUpdatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-actor-gardeners-create',
    page: ActorGardenersCreatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-actor-gardeners-edit',
    page: ActorGardenersUpdatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-actor-gardens-create',
    page: ActorGardensCreatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-actor-gardens-edit',
    page: ActorGardensUpdatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-bouquet-decoration-view',
    page: BouquetDecorationViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-bouquet-flowers-create',
    page: BouquetFlowersCreatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-bouquet-flowers-edit',
    page: BouquetFlowersUpdatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-bouquet-flowers-view',
    page: BouquetFlowersViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-bouquet-origin-table',
    page: BouquetOriginTablePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-bouquet-origin-view',
    page: BouquetOriginViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-bouquet-redflowers-edit',
    page: BouquetRedFlowersUpdatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-bouquet-redflowers-table',
    page: BouquetRedFlowersTablePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-bouquet-redflowers-view',
    page: BouquetRedFlowersViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-bouquetplan-flowers-view',
    page: BouquetPlanFlowersViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-bouquetplan-roses-view',
    page: BouquetPlanRosesViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-floristinfo-createbouquet-output',
    page: FloristInfoCreateBouquetOperationOutputPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-floristinfo-createbouquetplan-output',
    page: FloristInfoCreateBouquetPlanOperationOutputPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-floristinfo-decorategarden-output',
    page: FloristInfoDecorateGardenOperationOutputPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-flowergarden-equipment-view',
    page: FlowerGardenEquipmentViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-flowergarden-extragnome-view',
    page: FlowerGardenExtraGnomeViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-flowergarden-flowers-view',
    page: FlowerGardenFlowersViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-flowergarden-gnome-view',
    page: FlowerGardenGnomeViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-flowergarden-lawn-view',
    page: FlowerGardenLawnViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-flowergarden-redflowers-view',
    page: FlowerGardenRedFlowersViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-garden-equipment-table',
    page: GardenEquipmentTablePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-garden-equipment-view',
    page: GardenEquipmentViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-garden-extragnome-table',
    page: GardenExtraGnomeTablePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-garden-extragnome-view',
    page: GardenExtraGnomeViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-garden-firstworkingequipment-table',
    page: GardenFirstWorkingEquipmentTablePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-garden-firstworkingequipment-view',
    page: GardenFirstWorkingEquipmentViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-garden-flowers-create',
    page: GardenFlowersCreatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-garden-flowers-edit',
    page: GardenFlowersUpdatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-garden-flowers-view',
    page: GardenFlowersViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-garden-gnome-view',
    page: GardenGnomeViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-garden-lawn-table',
    page: GardenLawnTablePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-garden-lawn-view',
    page: GardenLawnViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-garden-redflowers-edit',
    page: GardenRedFlowersUpdatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-garden-redflowers-table',
    page: GardenRedFlowersTablePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-garden-redflowers-view',
    page: GardenRedFlowersViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-garden-workingequipment-table',
    page: GardenWorkingEquipmentTablePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-garden-workingequipment-view',
    page: GardenWorkingEquipmentViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-gardeninfo-daisies-view',
    page: GardenInfoDaisiesViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-gardeninfo-delicateflowers-view',
    page: GardenInfoDelicateFlowersViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-gardeninfo-equipment-table',
    page: GardenInfoEquipmentTablePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-gardeninfo-equipment-view',
    page: GardenInfoEquipmentViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-gardeninfo-extragnome-table',
    page: GardenInfoExtraGnomeTablePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-gardeninfo-extragnome-view',
    page: GardenInfoExtraGnomeViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-gardeninfo-firstworkingequipment-table',
    page: GardenInfoFirstWorkingEquipmentTablePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-gardeninfo-firstworkingequipment-view',
    page: GardenInfoFirstWorkingEquipmentViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-gardeninfo-flowers-view',
    page: GardenInfoFlowersViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-gardeninfo-gnome-view',
    page: GardenInfoGnomeViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-gardeninfo-lawn-view',
    page: GardenInfoLawnViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-gardeninfo-onedaisy-table',
    page: GardenInfoOneDaisyTablePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-gardeninfo-onedaisy-view',
    page: GardenInfoOneDaisyViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-gardeninfo-redflowers-view',
    page: GardenInfoRedFlowersViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-gardeninfo-welcomeflower-view',
    page: GardenInfoWelcomeFlowerViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-gardeninfo-workingequipment-view',
    page: GardenInfoWorkingEquipmentViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-gardenplan-allflowers-view',
    page: GardenPlanAllFlowersViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-gardenplan-anygnome-view',
    page: GardenPlanAnyGnomeViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-gardenplan-flowers-view',
    page: GardenPlanFlowersViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-gardenplan-gnome-view',
    page: GardenPlanGnomeViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-gardenerinfo-creategarden-input',
    page: GardenerInfoCreateGardenOperationInputPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-gardenerinfo-growflowers-input',
    page: GardenerInfoGrowFlowersOperationInputPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-gardenerinfo-mownthelawn-input',
    page: GardenerInfoMownTheLawnOperationInputPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-gardenerinfo-pickflowers-input',
    page: GardenerInfoPickFlowersOperationInputPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-gardenerinfo-pickflowers-output',
    page: GardenerInfoPickFlowersOperationOutputPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-lawn-extragnome-table',
    page: LawnExtraGnomeTablePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-lawn-extragnome-view',
    page: LawnExtraGnomeViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-lawn-flowers-create',
    page: LawnFlowersCreatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-lawn-flowers-edit',
    page: LawnFlowersUpdatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-lawn-flowers-view',
    page: LawnFlowersViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-lawn-gnome-view',
    page: LawnGnomeViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-lawn-neighbours-table',
    page: LawnNeighboursTablePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-lawn-neighbours-view',
    page: LawnNeighboursViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-lawn-redflowers-edit',
    page: LawnRedFlowersUpdatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-lawn-redflowers-table',
    page: LawnRedFlowersTablePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testoperationparameters-lawn-redflowers-view',
    page: LawnRedFlowersViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
];

const List<AutoRoute> genericRoutes = [
  CustomRoute(
    page: TestOperationParametersActorSettingsPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
  ),
  CustomRoute(
    page: TestOperationParametersActorErrorPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
  ),
  CustomRoute(
    page: TestOperationParametersActorBlankPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
  ),
];

const List<AutoRoute> allRoutes = [...bookmarkableRoutes, ...otherRoutes, ...genericRoutes];

@MaterialAutoRouter(preferRelativeImports: true, routes: allRoutes)
class $Router {}
