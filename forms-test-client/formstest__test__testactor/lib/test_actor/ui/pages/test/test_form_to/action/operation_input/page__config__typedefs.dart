//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: FormsTest::test::TestActor

part of test_actor.ui.pages.test.test_form_to.action.operation_input;

typedef TestTestFormTOActionOperationInputOperationCall = Future<void> Function({
  NavigationState navigation,
  TestTestFormTOActionOperationInputPageStore pageStore,
  TestActionInputStore targetStore,
});

typedef TestTestFormTOActionOperationInputOperationCallSuccess = Future<void> Function({
  NavigationState navigation,
  TestTestFormTOActionOperationInputPageStore pageStore,
  TestActionInputStore targetStore,
});

typedef TestTestFormTOActionOperationInputPageBackAction = Future<void> Function({
  NavigationState navigation,
  TestTestFormTOActionOperationInputPageStore pageStore,
});

typedef TestTestFormTOActionOperationInputPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  TestTestFormTOActionOperationInputPageStore pageStore,
  TestActionInputStore targetStore,
});

typedef TestTestFormTOActionOperationInputPostA1Changed = Function(dynamic value,
    {TestTestFormTOActionOperationInputPageStore pageStore, TestActionInputStore targetStore});

typedef TestTestFormTOActionOperationInputPostA2Changed = Function(dynamic value,
    {TestTestFormTOActionOperationInputPageStore pageStore, TestActionInputStore targetStore});
