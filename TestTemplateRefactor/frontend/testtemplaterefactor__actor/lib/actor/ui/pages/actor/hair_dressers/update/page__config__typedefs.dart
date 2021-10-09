//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestTemplateRefactor::Actor

part of actor.ui.pages.actor.hair_dressers.update;

typedef ActorHairDressersUpdatePageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorHairDressersUpdatePageStore pageStore,
});

typedef ActorHairDressersUpdatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorHairDressersUpdatePageStore pageStore,
  HairDresserStore targetStore,
});

typedef ActorHairDressersUpdatePostNameChanged = Function(dynamic value, {ActorHairDressersUpdatePageStore pageStore, HairDresserStore targetStore});
