//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.garden.working_equipment.table;

typedef GardenWorkingEquipmentTablePageBackAction = Future<void> Function({
  NavigationState navigation,
  GardenWorkingEquipmentTablePageStore pageStore,
});

typedef GardenWorkingEquipmentTablePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  GardenWorkingEquipmentTablePageStore pageStore,
  GardenStore ownerStore,
});
