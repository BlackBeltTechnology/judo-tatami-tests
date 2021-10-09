//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOptionalType::Actor

part of actor.ui.pages.actor.e_banks.update;

typedef ActorEBanksUpdatePageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorEBanksUpdatePageStore pageStore,
});

typedef ActorEBanksUpdatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorEBanksUpdatePageStore pageStore,
  BankStore targetStore,
});

typedef ActorEBanksUpdatePostNameChanged = Function(dynamic value, {ActorEBanksUpdatePageStore pageStore, BankStore targetStore});

typedef ActorEBanksUpdatePostAddressChanged = Function(dynamic value, {ActorEBanksUpdatePageStore pageStore, BankStore targetStore});
