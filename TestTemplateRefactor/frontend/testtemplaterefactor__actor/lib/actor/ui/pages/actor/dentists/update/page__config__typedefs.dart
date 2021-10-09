//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestTemplateRefactor::Actor

part of actor.ui.pages.actor.dentists.update;

typedef ActorDentistsUpdatePageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorDentistsUpdatePageStore pageStore,
});

typedef ActorDentistsUpdatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorDentistsUpdatePageStore pageStore,
  DentistStore targetStore,
});

typedef ActorDentistsUpdatePostNameChanged = Function(dynamic value, {ActorDentistsUpdatePageStore pageStore, DentistStore targetStore});
