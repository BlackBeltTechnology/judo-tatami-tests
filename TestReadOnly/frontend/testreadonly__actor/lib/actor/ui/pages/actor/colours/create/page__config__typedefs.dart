//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestReadOnly::Actor

part of actor.ui.pages.actor.colours.create;

typedef ActorColoursCreatePageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorColoursCreatePageStore pageStore,
});

typedef ActorColoursCreatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorColoursCreatePageStore pageStore,
  ColourInfoStore targetStore,
});

typedef ActorColoursCreatePostNameChanged = Function(dynamic value, {ActorColoursCreatePageStore pageStore, ColourInfoStore targetStore});

typedef ActorColoursCreatePostRedChanged = Function(dynamic value, {ActorColoursCreatePageStore pageStore, ColourInfoStore targetStore});

typedef ActorColoursCreatePostGreenChanged = Function(dynamic value, {ActorColoursCreatePageStore pageStore, ColourInfoStore targetStore});

typedef ActorColoursCreatePostBlueChanged = Function(dynamic value, {ActorColoursCreatePageStore pageStore, ColourInfoStore targetStore});
