//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: FormsTest::test::TestActor

part of test_actor.ui.pages.test.test_form_to.multiple_other_assoc_to.view;

typedef TestTestFormTOMultipleOtherAssocTOViewPageBackAction = Future<void> Function({
  NavigationState navigation,
  TestTestFormTOMultipleOtherAssocTOViewPageStore pageStore,
});

typedef TestTestFormTOMultipleOtherAssocTOViewPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  TestTestFormTOMultipleOtherAssocTOViewPageStore pageStore,
  TestTestFormTOStore ownerStore,
  TestOtherAssocTOStore targetStore,
});
