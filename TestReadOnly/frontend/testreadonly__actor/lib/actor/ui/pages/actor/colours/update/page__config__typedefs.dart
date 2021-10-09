//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestReadOnly::Actor

part of actor.ui.pages.actor.colours.update;

typedef ActorColoursUpdatePageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorColoursUpdatePageStore pageStore,
});

typedef ActorColoursUpdatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorColoursUpdatePageStore pageStore,
  ColourInfoStore targetStore,
});

typedef ActorColoursUpdatePostNameChanged = Function(dynamic value, {ActorColoursUpdatePageStore pageStore, ColourInfoStore targetStore});

typedef ActorColoursUpdatePostRedChanged = Function(dynamic value, {ActorColoursUpdatePageStore pageStore, ColourInfoStore targetStore});

typedef ActorColoursUpdatePostGreenChanged = Function(dynamic value, {ActorColoursUpdatePageStore pageStore, ColourInfoStore targetStore});

typedef ActorColoursUpdatePostBlueChanged = Function(dynamic value, {ActorColoursUpdatePageStore pageStore, ColourInfoStore targetStore});
