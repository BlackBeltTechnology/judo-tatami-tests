
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestTransientRange::Actor

part of actor.ui.pages.actor.windows.create;


typedef ActorWindowsCreatePageBackAction = Future<void> Function({
    NavigationState navigation,
    ActorWindowsCreatePageStore pageStore,
});

typedef ActorWindowsCreatePageExtendActions = List<Widget> Function(List<Widget> originalListOfActions, {
    BuildContext context,
    NavigationState navigation,
    ActorWindowsCreatePageStore pageStore,
        WindowStore targetStore,
});

        typedef ActorWindowsCreatePostCityChanged = Function(dynamic value, {
            ActorWindowsCreatePageStore pageStore,
            WindowStore targetStore
        });

        typedef ActorWindowsCreatePostSumChanged = Function(dynamic value, {
            ActorWindowsCreatePageStore pageStore,
            WindowStore targetStore
        });

