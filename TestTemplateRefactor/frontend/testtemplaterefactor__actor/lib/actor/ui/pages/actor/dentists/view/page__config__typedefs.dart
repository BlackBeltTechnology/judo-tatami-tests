//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestTemplateRefactor::Actor

part of actor.ui.pages.actor.dentists.view;

typedef ActorDentistsViewPageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorDentistsViewPageStore pageStore,
});

typedef ActorDentistsViewPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorDentistsViewPageStore pageStore,
  DentistStore targetStore,
});
