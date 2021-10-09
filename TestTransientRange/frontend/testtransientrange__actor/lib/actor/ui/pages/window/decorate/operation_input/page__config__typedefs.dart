
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestTransientRange::Actor

part of actor.ui.pages.window.decorate.operation_input;

        typedef WindowDecorateOperationInputOperationCall = Future<void> Function({
            NavigationState navigation,
            WindowDecorateOperationInputPageStore pageStore,
            WallShelfStore targetStore,
        });

        typedef WindowDecorateOperationInputOperationCallSuccess = Future<void> Function({
            NavigationState navigation,
            WindowDecorateOperationInputPageStore pageStore,
            WallShelfStore targetStore,
        });

typedef WindowDecorateOperationInputPageBackAction = Future<void> Function({
    NavigationState navigation,
    WindowDecorateOperationInputPageStore pageStore,
});

typedef WindowDecorateOperationInputPageExtendActions = List<Widget> Function(List<Widget> originalListOfActions, {
    BuildContext context,
    NavigationState navigation,
    WindowDecorateOperationInputPageStore pageStore,
        WallShelfStore targetStore,
});

        typedef WindowDecorateOperationInputPostSizeChanged = Function(dynamic value, {
            WindowDecorateOperationInputPageStore pageStore,
            WallShelfStore targetStore
        });

