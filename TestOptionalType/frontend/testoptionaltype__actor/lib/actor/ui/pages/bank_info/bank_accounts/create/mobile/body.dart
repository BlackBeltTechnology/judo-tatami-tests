//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestOptionalType::Actor
// Container: mobile

part of actor.ui.pages.bank_info.bank_accounts.create;

Widget getBankInfoBankAccountsCreateMobilePage(BuildContext context, BankAccountInfoStore targetStore, BankInfoStore ownerStore,
    BankInfoBankAccountsCreatePageStore pageStore, BankInfoBankAccountsCreateConfig pageConfig, Map inputWidgetKeyMap) {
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
            row: 7.0,
            children: [
              JudoRow(
                mainAxisAlignment: MainAxisAlignment.start,
                col: 4.0,
                row: 7.0,
                children: [
                  JudoColumn(
                    mainAxisAlignment: MainAxisAlignment.center,
                    col: 4.0,
                    row: 7.0,
                    children: [
                      JudoRow(
                        mainAxisAlignment: MainAxisAlignment.start,
                        col: 4.0,
                        row: 1.0,
                        children: [
                          Observer(
                            builder: (_) => JudoSwitch(
                              col: 4.0,
                              errorMessage: pageStore.validationAttributeErrorMessageMap['credit'].message,
                              label: AppLocalizations.of(context).lookUpValue(context, 'Credit'),
                              icon: Icon(getIconByString('check_box')),
                              initialValue: targetStore.credit,
                              onChanged: (value) {
                                targetStore.setCredit(value);
                                if (pageConfig.postCreditChanged != null) {
                                  pageConfig.postCreditChanged(targetStore.credit, pageStore: pageStore, targetStore: targetStore);
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                      JudoRow(
                        mainAxisAlignment: MainAxisAlignment.start,
                        col: 4.0,
                        row: 1.0,
                        children: [
                          Observer(
                              builder: (_) => JudoInputText(
                                    key: inputWidgetKeyMap['number'],
                                    errorMessage: pageStore.validationAttributeErrorMessageMap['number'].message,
                                    col: 4.0,
                                    maxLength: 255 ?? 250,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Number'),
                                    icon: Icon(getIconByString('text_fields')),
                                    initialValue: targetStore.number,
                                    mandatory: true,
                                    onChanged: (value) => targetStore.setNumber(value.toString()),
                                    onBlur: () {
                                      if (pageConfig.postNumberChanged != null) {
                                        pageConfig.postNumberChanged(targetStore.number, pageStore: pageStore, targetStore: targetStore);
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
                                    key: inputWidgetKeyMap['withdrawal'],
                                    errorMessage: pageStore.validationAttributeErrorMessageMap['withdrawal'].message,
                                    col: 4.0,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Withdrawal'),
                                    icon: Icon(getIconByString('dialpad')),
                                    initialValue: targetStore.withdrawal?.toString(),
                                    onChanged: (value) => targetStore.setWithdrawal(int.parse(value)),
                                    onBlur: () {
                                      if (pageConfig.postWithdrawalChanged != null) {
                                        pageConfig.postWithdrawalChanged(targetStore.withdrawal, pageStore: pageStore, targetStore: targetStore);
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
                                    key: inputWidgetKeyMap['deposit'],
                                    errorMessage: pageStore.validationAttributeErrorMessageMap['deposit'].message,
                                    col: 4.0,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Deposit'),
                                    icon: Icon(getIconByString('dialpad')),
                                    initialValue: targetStore.deposit?.toString(),
                                    onChanged: (value) => targetStore.setDeposit(int.parse(value)),
                                    onBlur: () {
                                      if (pageConfig.postDepositChanged != null) {
                                        pageConfig.postDepositChanged(targetStore.deposit, pageStore: pageStore, targetStore: targetStore);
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
                                    col: 4.0,
                                    disabled: pageStore.pageState.disabledByLoading || true || targetStore.bank == null,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Bank'),
                                    icon: Icon(getIconByString('table_rows')),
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
                                    key: inputWidgetKeyMap['balance'],
                                    errorMessage: pageStore.validationAttributeErrorMessageMap['balance'].message,
                                    col: 4.0,
                                    readOnly: true,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Balance'),
                                    icon: Icon(getIconByString('dialpad')),
                                    initialValue: targetStore.balance?.toString(),
                                    onChanged: (value) => targetStore.setBalance(int.parse(value)),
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
                                    key: inputWidgetKeyMap['bankName'],
                                    errorMessage: pageStore.validationAttributeErrorMessageMap['bankName'].message,
                                    col: 4.0,
                                    maxLength: 255 ?? 250,
                                    readOnly: true,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Bank Name'),
                                    icon: Icon(getIconByString('text_fields')),
                                    initialValue: targetStore.bankName,
                                    onChanged: (value) => targetStore.setBankName(value.toString()),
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
