
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.layoutTypes.?[original]
// Path expression: 'lib/'+#path(#application.actor.name)+'/ui/routes/router.dart'
// Overwrite: true
// Template name: flutter/lib/ui/routes/router.dart.hbs
// Application: TestUpdateAction::Employee

import 'package:auto_route/auto_route.dart';
import 'package:auto_route/auto_route_annotations.dart';
import '../guards/auth_guard.dart';
import '../pages/package.dart';

const List<AutoRoute> bookmarkableRoutes = [
    CustomRoute(
        path: '/testupdateaction-employee-contractforaction-table',
        page: EmployeeContractForActionTablePage,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
        guards: [AuthGuard],
    ),
    CustomRoute(
        path: '/testupdateaction-employee-contractforaction-view/:id',
        page: EmployeeContractForActionViewPage,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
        guards: [AuthGuard],
    ),
];

const List<AutoRoute> otherRoutes = [
    CustomRoute(
        path: '/testupdateaction-contractforaction-contractaggregation-edit',
        page: ContractForActionContractAggregationUpdatePage,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
        guards: [AuthGuard],
    ),
    CustomRoute(
        path: '/testupdateaction-contractforaction-contractaggregation-view',
        page: ContractForActionContractAggregationViewPage,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
        guards: [AuthGuard],
    ),
    CustomRoute(
        path: '/testupdateaction-contractforaction-contractreference-edit',
        page: ContractForActionContractReferenceUpdatePage,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
        guards: [AuthGuard],
    ),
    CustomRoute(
        path: '/testupdateaction-contractforaction-contractreference-table',
        page: ContractForActionContractReferenceTablePage,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
        guards: [AuthGuard],
    ),
    CustomRoute(
        path: '/testupdateaction-contractforaction-contractreference-view',
        page: ContractForActionContractReferenceViewPage,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
        guards: [AuthGuard],
    ),
    CustomRoute(
        path: '/testupdateaction-contractforaction-contracts2-edit',
        page: ContractForActionContracts2UpdatePage,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
        guards: [AuthGuard],
    ),
    CustomRoute(
        path: '/testupdateaction-contractforaction-contracts2-table',
        page: ContractForActionContracts2TablePage,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
        guards: [AuthGuard],
    ),
    CustomRoute(
        path: '/testupdateaction-contractforaction-contracts2-view',
        page: ContractForActionContracts2ViewPage,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
        guards: [AuthGuard],
    ),
    CustomRoute(
        path: '/testupdateaction-contractforaction-partners-edit',
        page: ContractForActionPartnersUpdatePage,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
        guards: [AuthGuard],
    ),
    CustomRoute(
        path: '/testupdateaction-contractforaction-partners-view',
        page: ContractForActionPartnersViewPage,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
        guards: [AuthGuard],
    ),
    CustomRoute(
        initial: true,
        path: '/',
        page: EmployeeDashboardPage,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
        guards: [AuthGuard],
    ),
];

const List<AutoRoute> genericRoutes = [
    CustomRoute(
        page: TestUpdateActionEmployeeSettingsPage,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    ),
    CustomRoute(
        page: TestUpdateActionEmployeeErrorPage,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    ),
    CustomRoute(
        page: TestUpdateActionEmployeeBlankPage,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    ),
];

const List<AutoRoute> allRoutes = [...bookmarkableRoutes, ...otherRoutes, ...genericRoutes];

@MaterialAutoRouter(preferRelativeImports: true, routes: allRoutes)
class $Router {}
