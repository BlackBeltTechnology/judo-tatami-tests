//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.garden.first_working_equipment.view;

typedef GardenFirstWorkingEquipmentViewPageBackAction = Future<void> Function({
  NavigationState navigation,
  GardenFirstWorkingEquipmentViewPageStore pageStore,
});

typedef GardenFirstWorkingEquipmentViewPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  GardenFirstWorkingEquipmentViewPageStore pageStore,
  GardenStore ownerStore,
  EquipmentStore targetStore,
});
