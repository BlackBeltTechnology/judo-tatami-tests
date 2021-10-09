//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestOperationParameters::Actor
// Container: desktop

part of actor.ui.pages.actor.gardeners.update;

Widget getActorGardenersUpdateDesktopPage(BuildContext context, GardenerInfoStore targetStore, ActorGardenersUpdatePageStore pageStore,
    ActorGardenersUpdateConfig pageConfig, Map inputWidgetKeyMap) {
  final navigation = locator<NavigationState>();
  final tabService = locator<TabService>();

  return Scrollbar(
    isAlwaysShown: true,
    child: CustomScrollView(slivers: [
      SliverFillRemaining(
        hasScrollBody: false,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          JudoColumn(
            col: 12.0,
            row: 13.0,
            children: [
              JudoColumn(
                crossAxisAlignment: CrossAxisAlignment.start,
                col: 12.0,
                row: 13.0,
                children: [
                  JudoColumn(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    col: 12.0,
                    row: 13.0,
                    children: [
                      JudoRow(
                        col: 12.0,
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
                          JudoSpacer(
                            col: 8.0,
                          ),
                        ],
                      ),
                      JudoRow(
                        col: 12.0,
                        row: 2.0,
                        children: [
                          JudoColumn(
                            col: 4.0,
                            row: 2.0,
                            children: [
                              JudoLabel(
                                col: 4.0,
                                label: AppLocalizations.of(context).lookUpValue(context, 'Text Field'),
                              ),
                              JudoText(
                                col: 4.0,
                                text: AppLocalizations.of(context).lookUpValue(context, 'operation with entity type input 0..1 - no confirmation'),
                              ),
                            ],
                          ),
                          JudoSpacer(
                            col: 8.0,
                            row: 2.0,
                          ),
                        ],
                      ),
                      JudoRow(
                        col: 12.0,
                        row: 1.0,
                        children: [
                          Observer(
                              builder: (_) => JudoButton(
                                    loadingState: pageStore.mownTheLawnLoadingState,
                                    col: 4.0,
                                    disabled: pageStore.pageState.disabledByLoading || true,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'mownTheLawn'),
                                  )),
                          JudoSpacer(
                            col: 8.0,
                          ),
                        ],
                      ),
                      JudoRow(
                        col: 12.0,
                        row: 2.0,
                        children: [
                          JudoColumn(
                            col: 4.0,
                            row: 2.0,
                            children: [
                              JudoLabel(
                                col: 4.0,
                                label: AppLocalizations.of(context).lookUpValue(context, 'Text Field 2'),
                              ),
                              JudoText(
                                col: 4.0,
                                text: AppLocalizations.of(context)
                                    .lookUpValue(context, 'operation with mapped transfer object type input 0..1 - conditional confirmation'),
                              ),
                            ],
                          ),
                          JudoSpacer(
                            col: 8.0,
                            row: 2.0,
                          ),
                        ],
                      ),
                      JudoRow(
                        col: 12.0,
                        row: 1.0,
                        children: [
                          Observer(
                              builder: (_) => JudoButton(
                                    loadingState: pageStore.growFlowersLoadingState,
                                    col: 4.0,
                                    disabled: pageStore.pageState.disabledByLoading || true,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Grow Flowers'),
                                    icon: Icon(getIconByString('local_florist')),
                                  )),
                          JudoSpacer(
                            col: 8.0,
                          ),
                        ],
                      ),
                      JudoRow(
                        col: 12.0,
                        row: 2.0,
                        children: [
                          JudoColumn(
                            col: 4.0,
                            row: 2.0,
                            children: [
                              JudoLabel(
                                col: 4.0,
                                label: AppLocalizations.of(context).lookUpValue(context, 'Text Field 3'),
                              ),
                              JudoText(
                                col: 4.0,
                                text: AppLocalizations.of(context)
                                    .lookUpValue(context, 'operation with unmapped transfer object type input 0..1 - mandatory confirmation'),
                              ),
                            ],
                          ),
                          JudoSpacer(
                            col: 8.0,
                            row: 2.0,
                          ),
                        ],
                      ),
                      JudoRow(
                        col: 12.0,
                        row: 1.0,
                        children: [
                          Observer(
                              builder: (_) => JudoButton(
                                    loadingState: pageStore.createGardenLoadingState,
                                    col: 4.0,
                                    disabled: pageStore.pageState.disabledByLoading || true,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Create Garden'),
                                    icon: Icon(getIconByString('nature_people')),
                                  )),
                          JudoSpacer(
                            col: 8.0,
                          ),
                        ],
                      ),
                      JudoRow(
                        col: 12.0,
                        row: 2.0,
                        children: [
                          JudoColumn(
                            col: 4.0,
                            row: 2.0,
                            children: [
                              JudoLabel(
                                col: 4.0,
                                label: AppLocalizations.of(context).lookUpValue(context, 'textField_4'),
                              ),
                              JudoText(
                                col: 4.0,
                                text: AppLocalizations.of(context).lookUpValue(context, ''),
                              ),
                            ],
                          ),
                          JudoSpacer(
                            col: 8.0,
                            row: 2.0,
                          ),
                        ],
                      ),
                      JudoRow(
                        col: 12.0,
                        row: 1.0,
                        children: [
                          Observer(
                              builder: (_) => JudoButton(
                                    loadingState: pageStore.pickFlowersLoadingState,
                                    col: 4.0,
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
      )
    ]),
  );
}
