
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestTransientRange::Actor

part of actor.ui.pages.actor.windows.table;


typedef ActorWindowsTablePageBackAction = Future<void> Function({
    NavigationState navigation,
    ActorWindowsTablePageStore pageStore,
});

typedef ActorWindowsTablePageExtendActions = List<Widget> Function(List<Widget> originalListOfActions, {
    BuildContext context,
    NavigationState navigation,
    ActorWindowsTablePageStore pageStore,
});

