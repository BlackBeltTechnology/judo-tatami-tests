//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestReadOnly::Actor
// Container: mobile

part of actor.ui.pages.room_info.back_door.create;

Widget getRoomInfoBackDoorCreateMobilePage(BuildContext context, DoorInfoStore targetStore, RoomInfoStore ownerStore, RoomInfoBackDoorCreatePageStore pageStore,
    RoomInfoBackDoorCreateConfig pageConfig, Map inputWidgetKeyMap) {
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
                                    key: inputWidgetKeyMap['material'],
                                    errorMessage: pageStore.validationAttributeErrorMessageMap['material'].message,
                                    col: 4.0,
                                    icon: Icon(getIconByString('list')),
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Material'),
                                    disabled: !((targetStore?.selectMaterial) ?? false),
                                    mandatory: true,
                                    items: TestReadOnlyMaterial.values,
                                    value: targetStore.material,
                                    onChanged: (value) {
                                      targetStore.setMaterial(value);
                                      if (pageConfig.postMaterialChanged != null) {
                                        pageConfig.postMaterialChanged(targetStore.material, pageStore: pageStore, targetStore: targetStore);
                                      }
                                    },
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
                                    key: inputWidgetKeyMap['sign'],
                                    errorMessage: pageStore.validationAttributeErrorMessageMap['sign'].message,
                                    col: 4.0,
                                    maxLength: 255 ?? 250,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Sign'),
                                    icon: Icon(getIconByString('text_fields')),
                                    initialValue: targetStore.sign,
                                    onChanged: (value) => targetStore.setSign(value.toString()),
                                    onBlur: () {
                                      if (pageConfig.postSignChanged != null) {
                                        pageConfig.postSignChanged(targetStore.sign, pageStore: pageStore, targetStore: targetStore);
                                      }
                                    },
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
                              errorMessage: pageStore.validationAttributeErrorMessageMap['selectMaterial'].message,
                              label: AppLocalizations.of(context).lookUpValue(context, 'Select Material'),
                              icon: Icon(getIconByString('check_box')),
                              initialValue: targetStore.selectMaterial,
                              onChanged: (value) {
                                targetStore.setSelectMaterial(value);
                                if (pageConfig.postSelectMaterialChanged != null) {
                                  pageConfig.postSelectMaterialChanged(targetStore.selectMaterial, pageStore: pageStore, targetStore: targetStore);
                                }
                              },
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
