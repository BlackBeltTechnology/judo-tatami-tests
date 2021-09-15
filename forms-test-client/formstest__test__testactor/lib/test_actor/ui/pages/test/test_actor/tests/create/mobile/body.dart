//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: FormsTest::test::TestActor
// Container: mobile

part of test_actor.ui.pages.test.test_actor.tests.create;

Widget getTestTestActorTestsCreateMobilePage(BuildContext context, TestTestFormTOStore targetStore, TestTestActorTestsCreatePageStore pageStore,
    TestTestActorTestsCreateConfig pageConfig, Map inputWidgetKeyMap) {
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
                            errorMessage: pageStore.validationAttributeErrorMessageMap['booleanAttribute'].message,
                            label: AppLocalizations.of(context).lookUpValue(context, 'Boolean Attribute'),
                            icon: Icon(getIconByString('check_box')),
                            initialValue: targetStore.booleanAttribute,
                            onChanged: (value) => targetStore.setBooleanAttribute(value),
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
                            key: inputWidgetKeyMap['dateAttribute'],
                            errorMessage: pageStore.validationAttributeErrorMessageMap['dateAttribute'].message,
                            col: 4.0,

                            initialDate: targetStore.dateAttribute,
                            label: AppLocalizations.of(context).lookUpValue(context, 'Date Attribute'),

                            icon: Icon(getIconByString('calendar_today')),
                            readOnly: false,

                            onChanged: (value) => targetStore.setDateAttribute(value),
                            firstDate: DateTime(DateTime.now().year - 5), // TODO: revisit this line
                            lastDate: DateTime(DateTime.now().year + 5), // TODO: revisit this line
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
                            errorMessage: pageStore.validationAttributeErrorMessageMap['timeStampEnabler'].message,
                            label: AppLocalizations.of(context).lookUpValue(context, 'Time Stamp Enabler'),
                            icon: Icon(getIconByString('check_box')),
                            initialValue: targetStore.timeStampEnabler,
                            readOnly: true,
                            onChanged: (value) => targetStore.setTimeStampEnabler(value),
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
                                  key: inputWidgetKeyMap['integerAttribute'],
                                  errorMessage: pageStore.validationAttributeErrorMessageMap['integerAttribute'].message,
                                  col: 4.0,
                                  label: AppLocalizations.of(context).lookUpValue(context, 'Integer Attribute'),
                                  icon: Icon(getIconByString('dialpad')),
                                  initialValue: targetStore.integerAttribute?.toString(),
                                  readOnly: false,
                                  onChanged: (value) => targetStore.setIntegerAttribute(int.parse(value)),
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
                                  key: inputWidgetKeyMap['stringAttribute'],
                                  errorMessage: pageStore.validationAttributeErrorMessageMap['stringAttribute'].message,
                                  col: 4.0,
                                  maxLength: 255 ?? 250,
                                  label: AppLocalizations.of(context).lookUpValue(context, 'String Attribute'),
                                  icon: Icon(getIconByString('text_fields')),
                                  initialValue: targetStore.stringAttribute,
                                  readOnly: false,
                                  onChanged: (value) => targetStore.setStringAttribute(value.toString()),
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
                                  key: inputWidgetKeyMap['testAttribute'],
                                  errorMessage: pageStore.validationAttributeErrorMessageMap['testAttribute'].message,
                                  col: 4.0,
                                  maxLength: 255 ?? 250,
                                  label: AppLocalizations.of(context).lookUpValue(context, 'Test Attribute'),
                                  icon: Icon(getIconByString('text_fields')),
                                  initialValue: targetStore.testAttribute,
                                  readOnly: false,
                                  onChanged: (value) => targetStore.setTestAttribute(value.toString()),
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
                                  key: inputWidgetKeyMap['textAttribute'],
                                  errorMessage: pageStore.validationAttributeErrorMessageMap['textAttribute'].message,
                                  col: 4.0,
                                  maxLength: 250 ?? 250,
                                  label: AppLocalizations.of(context).lookUpValue(context, 'Text Attribute'),
                                  icon: Icon(getIconByString('text_fields')),
                                  initialValue: targetStore.textAttribute,
                                  readOnly: false,
                                  onChanged: (value) => targetStore.setTextAttribute(value.toString()),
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
                            key: inputWidgetKeyMap['timestampAttribute'],
                            errorMessage: pageStore.validationAttributeErrorMessageMap['timestampAttribute'].message,
                            col: 4.0,

                            disabled: !((targetStore?.timeStampEnabler) ?? false),
                            use24HourFormat: true,
                            initialDate: targetStore.timestampAttribute,
                            label: AppLocalizations.of(context).lookUpValue(context, 'Timestamp Attribute'),
                            icon: Icon(getIconByString('schedule')),

                            onChanged: (value) => targetStore.setTimestampAttribute(value),
                            firstDate: DateTime(DateTime.now().year - 5), // TODO: revisit this line
                            lastDate: DateTime(DateTime.now().year + 5), // TODO: revisit this line
                            readOnly: false,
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
                            errorMessage: pageStore.validationAttributeErrorMessageMap['integerEnabler'].message,
                            label: AppLocalizations.of(context).lookUpValue(context, 'Integer Enabler'),
                            icon: Icon(getIconByString('check_box')),
                            initialValue: targetStore.integerEnabler,
                            readOnly: true,
                            onChanged: (value) => targetStore.setIntegerEnabler(value),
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
