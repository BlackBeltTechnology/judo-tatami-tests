//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOptionalType::Actor

part of actor.ui.pages.actor.banks.create;

typedef ActorBanksCreatePageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorBanksCreatePageStore pageStore,
});

typedef ActorBanksCreatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorBanksCreatePageStore pageStore,
  BankInfoStore targetStore,
});

typedef ActorBanksCreatePostNameChanged = Function(dynamic value, {ActorBanksCreatePageStore pageStore, BankInfoStore targetStore});

typedef ActorBanksCreatePostAddressChanged = Function(dynamic value, {ActorBanksCreatePageStore pageStore, BankInfoStore targetStore});
