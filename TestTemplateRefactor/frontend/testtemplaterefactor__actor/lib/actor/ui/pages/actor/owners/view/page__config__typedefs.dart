//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestTemplateRefactor::Actor

part of actor.ui.pages.actor.owners.view;

typedef ActorOwnersViewPageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorOwnersViewPageStore pageStore,
});

typedef ActorOwnersViewPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorOwnersViewPageStore pageStore,
  OwnerInfoStore targetStore,
});
