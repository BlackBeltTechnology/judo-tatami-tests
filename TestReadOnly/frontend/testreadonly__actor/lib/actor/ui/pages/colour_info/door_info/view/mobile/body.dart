//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestReadOnly::Actor
// Container: mobile

part of actor.ui.pages.colour_info.door_info.view;

Widget getColourInfoDoorInfoViewMobilePage(BuildContext context, DoorInfoStore targetStore, ColourInfoStore ownerStore,
    ColourInfoDoorInfoViewPageStore pageStore, ColourInfoDoorInfoViewConfig pageConfig) {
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
            row: 3.0,
            children: [
              JudoRow(
                mainAxisAlignment: MainAxisAlignment.start,
                col: 4.0,
                row: 3.0,
                children: [
                  JudoColumn(
                    mainAxisAlignment: MainAxisAlignment.center,
                    col: 4.0,
                    row: 3.0,
                    children: [
                      JudoRow(
                        mainAxisAlignment: MainAxisAlignment.start,
                        col: 4.0,
                        row: 1.0,
                        children: [
                          Observer(
                              builder: (_) => JudoComboBox<TestReadOnlyMaterial>(
                                    key: UniqueKey(),
                                    col: 4.0,
                                    icon: Icon(getIconByString('list')),
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Material'),
                                    disabled: !((targetStore?.selectMaterial) ?? false),
                                    readOnly: true,
                                    mandatory: true,
                                    items: TestReadOnlyMaterial.values,
                                    value: targetStore.material,
                                    dropdownMenuShow: (value) => new DropdownMenuItem<TestReadOnlyMaterial>(
                                        value: value, child: new Text(AppLocalizations.of(context).lookUpValue(context, value.toString().split('.').last))),
                                  )),
                        ],
                      ),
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
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Sign'),
                                    icon: Icon(getIconByString('text_fields')),
                                    initialValue: targetStore.sign,
                                  )),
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
