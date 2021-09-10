//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestTransientFields::Actor
// Container: desktop

part of actor.ui.pages.confirmation_request.manager.create;

Widget getConfirmationRequestManagerCreateDesktopPage(BuildContext context, ManagerStore targetStore, ConfirmationRequestStore ownerStore,
    ConfirmationRequestManagerCreatePageStore pageStore, ConfirmationRequestManagerCreateConfig pageConfig, Map inputWidgetKeyMap) {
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
                    builder: (_) => JudoInputText(
                          key: inputWidgetKeyMap['name'],
                          errorMessage: pageStore.validationAttributeErrorMessageMap['name'].message,
                          col: 4.0,
                          maxLength: 255 ?? 250,
                          label: AppLocalizations.of(context).lookUpValue(context, 'Name'),
                          icon: Icon(getIconByString('text_fields')),
                          initialValue: targetStore.name,
                          readOnly: false,
                          onChanged: (value) => targetStore.setName(value.toString()),
                        )),
                Observer(
                    builder: (_) => JudoInputText(
                          key: inputWidgetKeyMap['email'],
                          errorMessage: pageStore.validationAttributeErrorMessageMap['email'].message,
                          col: 4.0,
                          maxLength: 255 ?? 250,
                          label: AppLocalizations.of(context).lookUpValue(context, 'Email'),
                          icon: Icon(getIconByString('text_fields')),
                          initialValue: targetStore.email,
                          readOnly: false,
                          onChanged: (value) => targetStore.setEmail(value.toString()),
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
