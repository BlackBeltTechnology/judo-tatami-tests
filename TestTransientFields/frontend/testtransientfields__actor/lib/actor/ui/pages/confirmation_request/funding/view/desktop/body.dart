//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestTransientFields::Actor
// Container: desktop

part of actor.ui.pages.confirmation_request.funding.view;

Widget getConfirmationRequestFundingViewDesktopPage(BuildContext context, FundingStore targetStore, ConfirmationRequestStore ownerStore,
    ConfirmationRequestFundingViewPageStore pageStore, ConfirmationRequestFundingViewConfig pageConfig) {
  final navigation = locator<NavigationState>();
  final tabService = locator<TabService>();

  return CustomScrollView(slivers: [
    SliverFillRemaining(
      hasScrollBody: false,
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        JudoColumn(
          col: 12.0,
          row: 1.0,
          children: [
            JudoRow(
              mainAxisAlignment: MainAxisAlignment.start,
              col: 12.0,
              row: 1.0,
              children: [
                Observer(
                    builder: (_) => JudoNumericInput(
                          key: UniqueKey(),
                          col: 4.0,
                          label: AppLocalizations.of(context).lookUpValue(context, 'Amount'),
                          icon: Icon(getIconByString('dialpad')),
                          initialValue: targetStore.amount?.toString(),
                          readOnly: true,
                        )),
                Observer(
                    builder: (_) => JudoInputText(
                          key: UniqueKey(),
                          col: 4.0,
                          maxLength: 255 ?? 250,
                          label: AppLocalizations.of(context).lookUpValue(context, 'Source'),
                          icon: Icon(getIconByString('text_fields')),
                          initialValue: targetStore.source_,
                          readOnly: true,
                        )),
                JudoSpacer(
                  col: 4.0,
                ),
              ],
            ),
          ],
        ),
      ]),
    )
  ]);
}
