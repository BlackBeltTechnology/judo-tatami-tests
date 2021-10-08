//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: FormsTest::test::TestActor
// Container: mobile

part of test_actor.ui.pages.test.test_form_to.action.operation_input;

Widget getTestTestFormTOActionOperationInputMobilePage(BuildContext context, TestActionInputStore targetStore,
    TestTestFormTOActionOperationInputPageStore pageStore, TestTestFormTOActionOperationInputConfig pageConfig, Map inputWidgetKeyMap) {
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
                                    key: inputWidgetKeyMap['a1'],
                                    errorMessage: pageStore.validationAttributeErrorMessageMap['a1'].message,
                                    col: 4.0,
                                    maxLength: 255 ?? 250,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'A 1'),
                                    icon: Icon(getIconByString('text_fields')),
                                    initialValue: targetStore.a1,
                                    readOnly: false,
                                    onChanged: (value) => targetStore.setA1(value.toString()),
                                    onBlur: () {
                                      if (pageConfig.postA1Changed != null) {
                                        pageConfig.postA1Changed(targetStore.a1, pageStore: pageStore, targetStore: targetStore);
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
                                    key: inputWidgetKeyMap['a2'],
                                    errorMessage: pageStore.validationAttributeErrorMessageMap['a2'].message,
                                    col: 4.0,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'A 2'),
                                    icon: Icon(getIconByString('dialpad')),
                                    initialValue: targetStore.a2?.toString(),
                                    readOnly: false,
                                    onChanged: (value) => targetStore.setA2(int.tryParse(value)),
                                    onBlur: () {
                                      if (pageConfig.postA2Changed != null) {
                                        pageConfig.postA2Changed(targetStore.a2, pageStore: pageStore, targetStore: targetStore);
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
                              builder: (_) => JudoButton(
                                    loadingState: pageStore.submitLoadingState,
                                    col: 4.0,
                                    disabled: pageStore.pageState.disabledByLoading || false,
                                    onPressed: () async {
                                      if (pageConfig.operationCall != null) {
                                        await pageConfig.operationCall(
                                          navigation: navigation,
                                          targetStore: targetStore,
                                          pageStore: pageStore,
                                        );
                                      } else {
                                        bool success = await pageStore.operationCall(targetStore, pageStore);
                                        if (success) {
                                          if (pageConfig.operationCallSuccess != null) {
                                            await pageConfig.operationCallSuccess(
                                              navigation: navigation,
                                              targetStore: targetStore,
                                              pageStore: pageStore,
                                            );
                                          } else {
                                            navigation.close(true); // must send back true to view page to trigger refresh if the operation call is successful
                                          }
                                        }
                                      }
                                    },
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Gyite Paci'),
                                  )),
                        ],
                      ),
                      JudoRow(
                        mainAxisAlignment: MainAxisAlignment.start,
                        col: 4.0,
                        row: 1.0,
                        children: [
                          Observer(
                              builder: (_) => JudoButton(
                                    col: 4.0,
                                    disabled: pageStore.pageState.disabledByLoading || navigation.stack.length == 0,
                                    onPressed: () {
                                      if (pageConfig.backAction != null) {
                                        pageConfig.backAction(navigation: navigation, pageStore: pageStore);
                                      } else {
                                        navigation.close();
                                      }
                                    },
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Naoszt megse'),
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
