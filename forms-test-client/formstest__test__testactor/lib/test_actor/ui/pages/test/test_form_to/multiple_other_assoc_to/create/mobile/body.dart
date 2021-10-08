//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: FormsTest::test::TestActor
// Container: mobile

part of test_actor.ui.pages.test.test_form_to.multiple_other_assoc_to.create;

Widget getTestTestFormTOMultipleOtherAssocTOCreateMobilePage(BuildContext context, TestOtherAssocTOStore targetStore, TestTestFormTOStore ownerStore,
    TestTestFormTOMultipleOtherAssocTOCreatePageStore pageStore, TestTestFormTOMultipleOtherAssocTOCreateConfig pageConfig, Map inputWidgetKeyMap) {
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
                                    key: inputWidgetKeyMap['attributeeeeee'],
                                    errorMessage: pageStore.validationAttributeErrorMessageMap['attributeeeeee'].message,
                                    col: 4.0,
                                    maxLength: 255 ?? 250,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Attributeeeeee'),
                                    icon: Icon(getIconByString('text_fields')),
                                    initialValue: targetStore.attributeeeeee,
                                    readOnly: false,
                                    onChanged: (value) => targetStore.setAttributeeeeee(value.toString()),
                                    onBlur: () {
                                      if (pageConfig.postAttributeeeeeeChanged != null) {
                                        pageConfig.postAttributeeeeeeChanged(targetStore.attributeeeeee, pageStore: pageStore, targetStore: targetStore);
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
                                    key: inputWidgetKeyMap['integeeeeer'],
                                    errorMessage: pageStore.validationAttributeErrorMessageMap['integeeeeer'].message,
                                    col: 4.0,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Integeeeeer'),
                                    icon: Icon(getIconByString('dialpad')),
                                    initialValue: targetStore.integeeeeer?.toString(),
                                    readOnly: false,
                                    onChanged: (value) => targetStore.setIntegeeeeer(int.tryParse(value)),
                                    onBlur: () {
                                      if (pageConfig.postIntegeeeeerChanged != null) {
                                        pageConfig.postIntegeeeeerChanged(targetStore.integeeeeer, pageStore: pageStore, targetStore: targetStore);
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
