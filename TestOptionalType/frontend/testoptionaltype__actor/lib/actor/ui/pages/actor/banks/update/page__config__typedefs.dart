//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOptionalType::Actor

part of actor.ui.pages.actor.banks.update;

typedef ActorBanksUpdatePageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorBanksUpdatePageStore pageStore,
});

typedef ActorBanksUpdatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorBanksUpdatePageStore pageStore,
  BankInfoStore targetStore,
});

typedef ActorBanksUpdatePostNameChanged = Function(dynamic value, {ActorBanksUpdatePageStore pageStore, BankInfoStore targetStore});

typedef ActorBanksUpdatePostAddressChanged = Function(dynamic value, {ActorBanksUpdatePageStore pageStore, BankInfoStore targetStore});
