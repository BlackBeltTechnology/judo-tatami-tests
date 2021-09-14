//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: FormsTest::test::TestActor
// Container: mobile

part of test_actor.ui.pages.test.test_actor.tests.view;

Widget getTestTestActorTestsViewMobilePage(
    BuildContext context, TestTestFormTOStore targetStore, TestTestActorTestsViewPageStore pageStore, TestTestActorTestsViewConfig pageConfig) {
  final navigation = locator<NavigationState>();
  final tabService = locator<TabService>();

  return CustomScrollView(slivers: [
    SliverFillRemaining(
      hasScrollBody: false,
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        JudoColumn(
          col: 4.0,
          row: 9.0,
          children: [
            JudoRow(
              mainAxisAlignment: MainAxisAlignment.start,
              col: 4.0,
              row: 9.0,
              children: [
                JudoColumn(
                  mainAxisAlignment: MainAxisAlignment.center,
                  col: 4.0,
                  row: 9.0,
                  children: [
                    JudoRow(
                      mainAxisAlignment: MainAxisAlignment.start,
                      col: 4.0,
                      row: 1.0,
                      children: [
                        Observer(
                          builder: (_) => JudoSwitch(
                            col: 4.0,
                            label: AppLocalizations.of(context).lookUpValue(context, 'Boolean Attribute'),
                            icon: Icon(getIconByString('check_box')),
                            initialValue: targetStore.booleanAttribute,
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
                          builder: (_) => JudoDateInput(
                            key: UniqueKey(),
                            col: 4.0,
                            initialDate: targetStore.dateAttribute,
                            label: AppLocalizations.of(context).lookUpValue(context, 'Date Attribute'),
                            icon: Icon(getIconByString('calendar_today')),
                            readOnly: true,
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
                          builder: (_) => JudoSwitch(
                            col: 4.0,
                            label: AppLocalizations.of(context).lookUpValue(context, 'Time Stamp Enabler'),
                            icon: Icon(getIconByString('check_box')),
                            initialValue: targetStore.timeStampEnabler,
                            readOnly: true,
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
                            builder: (_) => JudoNumericInput(
                                  key: UniqueKey(),
                                  col: 4.0,
                                  label: AppLocalizations.of(context).lookUpValue(context, 'Integer Attribute'),
                                  icon: Icon(getIconByString('dialpad')),
                                  initialValue: targetStore.integerAttribute?.toString(),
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
                                  label: AppLocalizations.of(context).lookUpValue(context, 'String Attribute'),
                                  icon: Icon(getIconByString('text_fields')),
                                  initialValue: targetStore.stringAttribute,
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
                                  label: AppLocalizations.of(context).lookUpValue(context, 'Test Attribute'),
                                  icon: Icon(getIconByString('text_fields')),
                                  initialValue: targetStore.testAttribute,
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
                                  maxLength: 250 ?? 250,
                                  label: AppLocalizations.of(context).lookUpValue(context, 'Text Attribute'),
                                  icon: Icon(getIconByString('text_fields')),
                                  initialValue: targetStore.textAttribute,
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
                          builder: (_) => JudoDateTimeInput(
                            key: UniqueKey(),
                            col: 4.0,
                            use24HourFormat: true,
                            initialDate: targetStore.timestampAttribute,
                            label: AppLocalizations.of(context).lookUpValue(context, 'Timestamp Attribute'),
                            icon: Icon(getIconByString('schedule')),
                            readOnly: true,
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
                          builder: (_) => JudoSwitch(
                            col: 4.0,
                            label: AppLocalizations.of(context).lookUpValue(context, 'Integer Enabler'),
                            icon: Icon(getIconByString('check_box')),
                            initialValue: targetStore.integerEnabler,
                            readOnly: true,
                          ),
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
  ]);
}
