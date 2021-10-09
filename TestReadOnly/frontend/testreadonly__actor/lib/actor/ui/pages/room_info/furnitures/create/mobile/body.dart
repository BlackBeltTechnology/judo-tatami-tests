//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestReadOnly::Actor
// Container: mobile

part of actor.ui.pages.room_info.furnitures.create;

Widget getRoomInfoFurnituresCreateMobilePage(BuildContext context, FurnitureInfoStore targetStore, RoomInfoStore ownerStore,
    RoomInfoFurnituresCreatePageStore pageStore, RoomInfoFurnituresCreateConfig pageConfig, Map inputWidgetKeyMap) {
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
                                    key: inputWidgetKeyMap['name'],
                                    errorMessage: pageStore.validationAttributeErrorMessageMap['name'].message,
                                    col: 4.0,
                                    maxLength: 255 ?? 250,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Name'),
                                    icon: Icon(getIconByString('text_fields')),
                                    initialValue: targetStore.name,
                                    onChanged: (value) => targetStore.setName(value.toString()),
                                    onBlur: () {
                                      if (pageConfig.postNameChanged != null) {
                                        pageConfig.postNameChanged(targetStore.name, pageStore: pageStore, targetStore: targetStore);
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
                              builder: (_) => JudoNumericInput(
                                    key: inputWidgetKeyMap['price'],
                                    errorMessage: pageStore.validationAttributeErrorMessageMap['price'].message,
                                    col: 4.0,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Price'),
                                    icon: Icon(getIconByString('dialpad')),
                                    initialValue: targetStore.price?.toString(),
                                    mandatory: true,
                                    onChanged: (value) => targetStore.setPrice(int.parse(value)),
                                    onBlur: () {
                                      if (pageConfig.postPriceChanged != null) {
                                        pageConfig.postPriceChanged(targetStore.price, pageStore: pageStore, targetStore: targetStore);
                                      }
                                    },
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
                                        key: inputWidgetKeyMap['material'],
                                        errorMessage: pageStore.validationAttributeErrorMessageMap['material'].message,
                                        col: 4.0,
                                        disabled: !((targetStore?.selectMaterial) ?? false),
                                        items: TestReadOnlyMaterial.values,
                                        getLabel: (element) => AppLocalizations.of(context).lookUpValue(context, element.toString().split('.').last),
                                        getValue: (element) => element,
                                        groupValue: targetStore.material,
                                        onChanged: (value) {
                                          targetStore.setMaterial(value);
                                          if (pageConfig.postMaterialChanged != null) {
                                            pageConfig.postMaterialChanged(targetStore.material, pageStore: pageStore, targetStore: targetStore);
                                          }
                                        },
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
