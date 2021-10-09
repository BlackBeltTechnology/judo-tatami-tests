
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestTransientRange::Actor

part of actor.ui.pages.actor.windows.update;


typedef ActorWindowsUpdatePageBackAction = Future<void> Function({
    NavigationState navigation,
    ActorWindowsUpdatePageStore pageStore,
});

typedef ActorWindowsUpdatePageExtendActions = List<Widget> Function(List<Widget> originalListOfActions, {
    BuildContext context,
    NavigationState navigation,
    ActorWindowsUpdatePageStore pageStore,
        WindowStore targetStore,
});

        typedef ActorWindowsUpdatePostCityChanged = Function(dynamic value, {
            ActorWindowsUpdatePageStore pageStore,
            WindowStore targetStore
        });

        typedef ActorWindowsUpdatePostSumChanged = Function(dynamic value, {
            ActorWindowsUpdatePageStore pageStore,
            WindowStore targetStore
        });

