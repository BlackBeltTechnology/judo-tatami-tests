//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestReadOnly::Actor
// Container: mobile

part of actor.ui.pages.room_info.colours.view;

Widget getRoomInfoColoursViewMobilePage(
    BuildContext context, ColourInfoStore targetStore, RoomInfoStore ownerStore, RoomInfoColoursViewPageStore pageStore, RoomInfoColoursViewConfig pageConfig) {
  final navigation = locator<NavigationState>();
  final tabService = locator<TabService>();

  return Scrollbar(
    isAlwaysShown: true,
    child: CustomScrollView(slivers: [
      SliverFillRemaining(
        hasScrollBody: false,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          JudoColumn(
            col: 4.0,
            row: 4.0,
            children: [
              JudoRow(
                mainAxisAlignment: MainAxisAlignment.start,
                col: 4.0,
                row: 4.0,
                children: [
                  JudoColumn(
                    mainAxisAlignment: MainAxisAlignment.center,
                    col: 4.0,
                    row: 4.0,
                    children: [
                      JudoRow(
                        mainAxisAlignment: MainAxisAlignment.start,
                        col: 4.0,
                        row: 1.0,
                        children: [
                          Observer(
                              builder: (_) => JudoInputText(
                                    key: UniqueKey(),
                                    col: 4.0,
                                    maxLength: 255 ?? 250,
                                    readOnly: true,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Name'),
                                    icon: Icon(getIconByString('text_fields')),
                                    initialValue: targetStore.name,
                                  )),
                        ],
                      ),
                      JudoRow(
                        mainAxisAlignment: MainAxisAlignment.start,
                        col: 4.0,
                        row: 1.0,
                        children: [
                          Observer(
                              builder: (_) => JudoNumericInput(
                                    key: UniqueKey(),
                                    col: 4.0,
                                    readOnly: true,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Red'),
                                    icon: Icon(getIconByString('dialpad')),
                                    initialValue: targetStore.red?.toString(),
                                  )),
                        ],
                      ),
                      JudoRow(
                        mainAxisAlignment: MainAxisAlignment.start,
                        col: 4.0,
                        row: 1.0,
                        children: [
                          Observer(
                              builder: (_) => JudoNumericInput(
                                    key: UniqueKey(),
                                    col: 4.0,
                                    readOnly: true,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Green'),
                                    icon: Icon(getIconByString('dialpad')),
                                    initialValue: targetStore.green?.toString(),
                                  )),
                        ],
                      ),
                      JudoRow(
                        mainAxisAlignment: MainAxisAlignment.start,
                        col: 4.0,
                        row: 1.0,
                        children: [
                          Observer(
                              builder: (_) => JudoNumericInput(
                                    key: UniqueKey(),
                                    col: 4.0,
                                    readOnly: true,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Blue'),
                                    icon: Icon(getIconByString('dialpad')),
                                    initialValue: targetStore.blue?.toString(),
                                  )),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ]),
      )
    ]),
  );
}
