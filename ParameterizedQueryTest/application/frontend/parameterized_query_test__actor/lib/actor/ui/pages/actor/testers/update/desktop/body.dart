//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #factoryExpressionForPageContainers(#application)
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: ParameterizedQueryTest::Actor
// Container: desktop

part of actor.ui.pages.actor.testers.update;

Widget getActorTestersUpdateDesktopPage(
    BuildContext context, TesterStore targetStore, ActorTestersUpdatePageStore pageStore, ActorTestersUpdateConfig pageConfig, Map inputWidgetKeyMap) {
  final navigation = locator<NavigationState>();
  final tabService = locator<TabService>();
  final messageHandler = locator<MessageHandler>();

  return Scrollbar(
    isAlwaysShown: true,
    child: CustomScrollView(slivers: [
      SliverFillRemaining(
        hasScrollBody: false,
        child: FocusTraversalGroup(
          policy: OrderedTraversalPolicy(),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            JudoColumn(
              col: 12.0,
              row: 2.0,
              children: [
                JudoColumn(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  col: 12.0,
                  row: 2.0,
                  children: [
                    JudoColumn(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      col: 12.0,
                      row: 2.0,
                      children: [
                        JudoRow(
                          col: 12.0,
                          row: 1.0,
                          children: [
                            Observer(
                                builder: (_) => JudoInputText(
                                      key: inputWidgetKeyMap['attribute'],
                                      order: 1,
                                      errorMessage: pageStore.validationAttributeErrorMessageMap['attribute'].message,
                                      col: 4.0,
                                      maxLength: 255 ?? 250,
                                      label: AppLocalizations.of(context).lookUpValue(context, 'Attribute'),
                                      icon: Icon(getIconByString('text_fields')),
                                      initialValue: targetStore.attribute,
                                      mandatory: true,
                                      onChanged: (value) {
                                        targetStore.setAttribute(value.toString());
                                      },
                                      onBlur: () {
                                        validateMissingRequiredAttribute(
                                            context, pageStore.validationAttributeErrorMessageMap['attribute'], targetStore.attribute);
                                        if (pageConfig.postAttributeChanged != null) {
                                          pageConfig.postAttributeChanged(targetStore.attribute, pageStore: pageStore, targetStore: targetStore);
                                        }
                                      },
                                    )),
                            JudoSpacer(
                              col: 8.0,
                            ),
                          ],
                        ),
                        JudoRow(
                          col: 12.0,
                          row: 1.0,
                          children: [
                            Observer(
                                builder: (_) => JudoButton(
                                      col: 4.0,
                                      label: AppLocalizations.of(context).lookUpValue(context, 'TestOp'),
                                      icon: Icon(getIconByString('chevron_right')),
                                      loadingState: pageStore.testOpButtonLoadingState,
                                      order: 2,
                                      disabled: pageStore.pageState.disabledByLoading || true,
                                    )),
                            JudoSpacer(
                              col: 8.0,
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
        ),
      )
    ]),
  );
}
