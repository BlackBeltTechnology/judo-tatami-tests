//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #factoryExpressionForOriginalPageContainers(#application)
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: ParameterizedQueryTest::Actor

part of actor.ui.pages.actor.testers.table;

typedef ActorTestersTablePageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorTestersTablePageStore pageStore,
});

typedef ActorTestersTablePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorTestersTablePageStore pageStore,
});

typedef ActorTestersTablePageActorTestersTableDataCell = DataCell Function(
  TesterStore targetStore,
  BuildContext context,
);

typedef ActorTestersTablePageActorTestersTableDataCellOnTap = Future<void> Function(
  BuildContext context,
  TesterStore targetStore,
  ActorTestersTablePageStore pageStore,
);

typedef ActorTestersTablePageTitleGenerator = String Function(
  BuildContext context,
  ActorTestersTablePageStore pageStore,
);
