//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestOperationParameters::Actor
// Container: desktop

part of actor.ui.pages.actor.gardeners.view;

Widget getActorGardenersViewDesktopPage(
    BuildContext context, GardenerInfoStore targetStore, ActorGardenersViewPageStore pageStore, ActorGardenersViewConfig pageConfig) {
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
                                    key: UniqueKey(),
                                    col: 4.0,
                                    maxLength: 255 ?? 250,
                                    readOnly: true,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Name'),
                                    icon: Icon(getIconByString('text_fields')),
                                    initialValue: targetStore.name,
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
                                    disabled: pageStore.pageState.disabledByLoading || false,
                                    onPressed: () async {
                                      var ret = await navigation.open(Routes.gardenerInfoMownTheLawnOperationInputPage, arguments:
                                          GardenerInfoMownTheLawnOperationInputPageArguments(
                                              operationCall: (LawnStore input, GardenerInfoMownTheLawnOperationInputPageStore inputPageStore) async {
                                        bool callSuccessful = true;

                                        await pageStore.testOperationParametersGardenerInfoMownTheLawn(input, targetStore).catchError((error) {
                                          ErrorHandler.showErrorSnack(context, error.message,
                                              validationAttributeErrorMessageMap: inputPageStore.validationAttributeErrorMessageMap);
                                          callSuccessful = false;
                                        });
                                        return callSuccessful;
                                      }));

                                      if (ret != null) {
                                        await pageStore
                                            .refreshGardenerInfo(targetStore)
                                            .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                      }
                                    },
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
                                    disabled: pageStore.pageState.disabledByLoading || false,
                                    onPressed: () async {
                                      var ret = await navigation.open(Routes.gardenerInfoGrowFlowersOperationInputPage, arguments:
                                          GardenerInfoGrowFlowersOperationInputPageArguments(
                                              operationCall: (GardenInfoStore input, GardenerInfoGrowFlowersOperationInputPageStore inputPageStore) async {
                                        bool callSuccessful = true;

                                        if (targetStore.nameStartsWithJ) {
                                          bool confirmation = await judoConfirmationDialog(
                                              context: context,
                                              confirmationMessage: AppLocalizations.of(context).lookUpValue(context, 'Are you sure you can grow flowers?'));
                                          if (!confirmation) {
                                            return false;
                                          }
                                        }

                                        await pageStore.testOperationParametersGardenerInfoGrowFlowers(input, targetStore).catchError((error) {
                                          ErrorHandler.showErrorSnack(context, error.message,
                                              validationAttributeErrorMessageMap: inputPageStore.validationAttributeErrorMessageMap);
                                          callSuccessful = false;
                                        });
                                        return callSuccessful;
                                      }));

                                      if (ret != null) {
                                        await pageStore
                                            .refreshGardenerInfo(targetStore)
                                            .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                      }
                                    },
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
                                    disabled: pageStore.pageState.disabledByLoading || false,
                                    onPressed: () async {
                                      var ret = await navigation.open(Routes.gardenerInfoCreateGardenOperationInputPage, arguments:
                                          GardenerInfoCreateGardenOperationInputPageArguments(
                                              operationCall: (GardenPlanStore input, GardenerInfoCreateGardenOperationInputPageStore inputPageStore) async {
                                        bool callSuccessful = true;

                                        bool confirmation = await judoConfirmationDialog(
                                            context: context,
                                            confirmationMessage:
                                                AppLocalizations.of(context).lookUpValue(context, 'Do you really want to create a new Garden?'));
                                        if (!confirmation) {
                                          return false;
                                        }

                                        await pageStore.testOperationParametersGardenerInfoCreateGarden(input, targetStore).catchError((error) {
                                          ErrorHandler.showErrorSnack(context, error.message,
                                              validationAttributeErrorMessageMap: inputPageStore.validationAttributeErrorMessageMap);
                                          callSuccessful = false;
                                        });
                                        return callSuccessful;
                                      }));

                                      if (ret != null) {
                                        await pageStore
                                            .refreshGardenerInfo(targetStore)
                                            .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                      }
                                    },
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
                                    disabled: pageStore.pageState.disabledByLoading || false,
                                    onPressed: () async {
                                      BouquetStore store;
                                      var ret = await navigation.open(Routes.gardenerInfoPickFlowersOperationInputPage, arguments:
                                          GardenerInfoPickFlowersOperationInputPageArguments(
                                              operationCall: (GardenInfoStore input, GardenerInfoPickFlowersOperationInputPageStore inputPageStore) async {
                                        bool callSuccessful = true;

                                        store = await pageStore.testOperationParametersGardenerInfoPickFlowers(input, targetStore).catchError((error) {
                                          ErrorHandler.showErrorSnack(context, error.message,
                                              validationAttributeErrorMessageMap: inputPageStore.validationAttributeErrorMessageMap);
                                          callSuccessful = false;
                                        });
                                        return callSuccessful;
                                      }));

                                      if (store != null) {
                                        await navigation.open(Routes.gardenerInfoPickFlowersOperationOutputPage,
                                            arguments: GardenerInfoPickFlowersOperationOutputPageArguments(targetStore: store));
                                      }

                                      if (ret != null) {
                                        await pageStore
                                            .refreshGardenerInfo(targetStore)
                                            .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                      }
                                    },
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
