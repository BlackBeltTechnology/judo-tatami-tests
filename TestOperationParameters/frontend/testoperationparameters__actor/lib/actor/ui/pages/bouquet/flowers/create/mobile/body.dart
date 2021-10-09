//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestOperationParameters::Actor
// Container: mobile

part of actor.ui.pages.bouquet.flowers.create;

Widget getBouquetFlowersCreateMobilePage(BuildContext context, FlowerStore targetStore, BouquetStore ownerStore, BouquetFlowersCreatePageStore pageStore,
    BouquetFlowersCreateConfig pageConfig, Map inputWidgetKeyMap) {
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
            row: 2.0,
            children: [
              JudoRow(
                mainAxisAlignment: MainAxisAlignment.start,
                col: 4.0,
                row: 2.0,
                children: [
                  JudoColumn(
                    mainAxisAlignment: MainAxisAlignment.center,
                    col: 4.0,
                    row: 2.0,
                    children: [
                      JudoRow(
                        mainAxisAlignment: MainAxisAlignment.start,
                        col: 4.0,
                        row: 1.0,
                        children: [
                          Observer(
                              builder: (_) => JudoInputText(
                                    key: inputWidgetKeyMap['colour'],
                                    errorMessage: pageStore.validationAttributeErrorMessageMap['colour'].message,
                                    col: 4.0,
                                    maxLength: 255 ?? 250,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Colour'),
                                    icon: Icon(getIconByString('text_fields')),
                                    initialValue: targetStore.colour,
                                    onChanged: (value) => targetStore.setColour(value.toString()),
                                    onBlur: () {
                                      if (pageConfig.postColourChanged != null) {
                                        pageConfig.postColourChanged(targetStore.colour, pageStore: pageStore, targetStore: targetStore);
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
                              builder: (_) => JudoComboBox<TypesFlowerType>(
                                    key: inputWidgetKeyMap['type'],
                                    errorMessage: pageStore.validationAttributeErrorMessageMap['type'].message,
                                    col: 4.0,
                                    icon: Icon(getIconByString('list')),
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Type'),
                                    items: TypesFlowerType.values,
                                    value: targetStore.type,
                                    onChanged: (value) {
                                      targetStore.setType(value);
                                      if (pageConfig.postTypeChanged != null) {
                                        pageConfig.postTypeChanged(targetStore.type, pageStore: pageStore, targetStore: targetStore);
                                      }
                                    },
                                    dropdownMenuShow: (value) => new DropdownMenuItem<TypesFlowerType>(
                                        value: value, child: new Text(AppLocalizations.of(context).lookUpValue(context, value.toString().split('.').last))),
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
