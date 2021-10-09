//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestReadOnly::Actor
// Container: mobile

part of actor.ui.pages.room_info.furnitures.view;

Widget getRoomInfoFurnituresViewMobilePage(BuildContext context, FurnitureInfoStore targetStore, RoomInfoStore ownerStore,
    RoomInfoFurnituresViewPageStore pageStore, RoomInfoFurnituresViewConfig pageConfig) {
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
            row: 5.0,
            children: [
              JudoRow(
                mainAxisAlignment: MainAxisAlignment.start,
                col: 4.0,
                row: 5.0,
                children: [
                  JudoColumn(
                    mainAxisAlignment: MainAxisAlignment.center,
                    col: 4.0,
                    row: 5.0,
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
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Price'),
                                    icon: Icon(getIconByString('dialpad')),
                                    initialValue: targetStore.price?.toString(),
                                  )),
                        ],
                      ),
                      JudoRow(
                        mainAxisAlignment: MainAxisAlignment.start,
                        col: 4.0,
                        row: 2.0,
                        children: [
                          JudoColumn(
                            col: 4.0,
                            row: 2.0,
                            children: [
                              JudoLabel(
                                col: 4.0,
                                label: AppLocalizations.of(context).lookUpValue(context, 'Material'),
                                icon: Icon(getIconByString('list')),
                                iconMargin: 4.0,
                              ),
                              Observer(
                                  builder: (_) => JudoRadio<TestReadOnlyMaterial>(
                                        key: UniqueKey(),
                                        col: 4.0,
                                        disabled: !((targetStore?.selectMaterial) ?? false),
                                        readOnly: true,
                                        items: TestReadOnlyMaterial.values,
                                        getLabel: (element) => AppLocalizations.of(context).lookUpValue(context, element.toString().split('.').last),
                                        getValue: (element) => element,
                                        groupValue: targetStore.material,
                                      )),
                            ],
                          ),
                        ],
                      ),
                      JudoRow(
                        mainAxisAlignment: MainAxisAlignment.start,
                        col: 4.0,
                        row: 1.0,
                        children: [
                          Observer(
                            builder: (_) => JudoSwitch(
                              col: 4.0,
                              label: AppLocalizations.of(context).lookUpValue(context, 'Select Material'),
                              icon: Icon(getIconByString('check_box')),
                              initialValue: targetStore.selectMaterial,
                              readOnly: true,
                            ),
                          ),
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
