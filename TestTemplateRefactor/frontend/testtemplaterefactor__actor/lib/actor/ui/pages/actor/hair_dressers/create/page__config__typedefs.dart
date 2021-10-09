//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestTemplateRefactor::Actor

part of actor.ui.pages.actor.hair_dressers.create;

typedef ActorHairDressersCreatePageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorHairDressersCreatePageStore pageStore,
});

typedef ActorHairDressersCreatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorHairDressersCreatePageStore pageStore,
  HairDresserStore targetStore,
});

typedef ActorHairDressersCreatePostNameChanged = Function(dynamic value, {ActorHairDressersCreatePageStore pageStore, HairDresserStore targetStore});
