//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestTemplateRefactor::Actor

part of actor.ui.pages.actor.owners.create;

typedef ActorOwnersCreatePageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorOwnersCreatePageStore pageStore,
});

typedef ActorOwnersCreatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorOwnersCreatePageStore pageStore,
  OwnerInfoStore targetStore,
});

typedef ActorOwnersCreatePostNameChanged = Function(dynamic value, {ActorOwnersCreatePageStore pageStore, OwnerInfoStore targetStore});
