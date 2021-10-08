//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: FormsTest::test::TestActor
// Container: mobile

part of test_actor.ui.pages.test.test_form_to.multiple_others.create;

Widget getTestTestFormTOMultipleOthersCreateMobilePage(BuildContext context, TestOtherTOStore targetStore, TestTestFormTOStore ownerStore,
    TestTestFormTOMultipleOthersCreatePageStore pageStore, TestTestFormTOMultipleOthersCreateConfig pageConfig, Map inputWidgetKeyMap) {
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
                                    key: inputWidgetKeyMap['attr1'],
                                    errorMessage: pageStore.validationAttributeErrorMessageMap['attr1'].message,
                                    col: 4.0,
                                    maxLength: 255 ?? 250,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Attr 1'),
                                    icon: Icon(getIconByString('text_fields')),
                                    initialValue: targetStore.attr1,
                                    readOnly: false,
                                    onChanged: (value) => targetStore.setAttr1(value.toString()),
                                    onBlur: () {
                                      if (pageConfig.postAttr1Changed != null) {
                                        pageConfig.postAttr1Changed(targetStore.attr1, pageStore: pageStore, targetStore: targetStore);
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
                                    key: inputWidgetKeyMap['attr2'],
                                    errorMessage: pageStore.validationAttributeErrorMessageMap['attr2'].message,
                                    col: 4.0,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Attr 2'),
                                    icon: Icon(getIconByString('dialpad')),
                                    initialValue: targetStore.attr2?.toString(),
                                    readOnly: false,
                                    onChanged: (value) => targetStore.setAttr2(int.tryParse(value)),
                                    onBlur: () {
                                      if (pageConfig.postAttr2Changed != null) {
                                        pageConfig.postAttr2Changed(targetStore.attr2, pageStore: pageStore, targetStore: targetStore);
                                      }
                                    },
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
