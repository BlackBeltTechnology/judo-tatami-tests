//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestTransientFields::Actor
// Container: mobile

part of actor.ui.pages.confirmation_request.manager.view;

Widget getConfirmationRequestManagerViewMobilePage(BuildContext context, ManagerStore targetStore, ConfirmationRequestStore ownerStore,
    ConfirmationRequestManagerViewPageStore pageStore, ConfirmationRequestManagerViewConfig pageConfig) {
  final navigation = locator<NavigationState>();
  final tabService = locator<TabService>();

  return CustomScrollView(slivers: [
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
                                  key: UniqueKey(),
                                  col: 4.0,
                                  maxLength: 255 ?? 250,
                                  label: AppLocalizations.of(context).lookUpValue(context, 'Name'),
                                  icon: Icon(getIconByString('text_fields')),
                                  initialValue: targetStore.name,
                                  readOnly: true,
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
                                  key: UniqueKey(),
                                  col: 4.0,
                                  maxLength: 255 ?? 250,
                                  label: AppLocalizations.of(context).lookUpValue(context, 'Email'),
                                  icon: Icon(getIconByString('text_fields')),
                                  initialValue: targetStore.email,
                                  readOnly: true,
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
  ]);
}
