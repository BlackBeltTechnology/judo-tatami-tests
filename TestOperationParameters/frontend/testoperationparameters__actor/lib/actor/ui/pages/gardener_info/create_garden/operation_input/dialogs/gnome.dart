//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #dialogFactoryExpressionForLinks(#application.links)
// Path expression: #dialogPath(#self.pageDefinition,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/select_dialog.dart.hbs
// Application: TestOperationParameters::Actor
// Page: TestOperationParameters::GardenerInfo.createGarden#Input
// Table: gnome

part of actor.ui.pages.gardener_info.create_garden.operation_input;

class GardenerInfoCreateGardenOperationInputGnomeDialogStore extends _GardenerInfoCreateGardenOperationInputGnomeDialogStore
    with _$GardenerInfoCreateGardenOperationInputGnomeDialogStore {}

abstract class _GardenerInfoCreateGardenOperationInputGnomeDialogStore with Store {
  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'hatColour', attributeLabel: 'hatColour', filterType: FilterType.string),
  ];

  String mask = '{hatColour}';

  int tableQueryLimit = (1.0 - 2).round() < 5 ? 5 : (1.0 - 2).round();

  @computed
  double get getInputWidgetsHeight => availableFilterList.length * JudoComponentCustomizer.get().getLineHeight();

  @computed
  bool get searchButtonEnabled => availableFilterList.isNotEmpty;

  @observable
  ObservableList<FilterStore> availableFilterList = <FilterStore>[].asObservable();

  @action
  void addNewFilter(FilterStore newFilterStore) => availableFilterList.add(FilterStore.clone(newFilterStore));

  @observable
  int numberOfColumns = 0;

  @observable
  int numberOfColumnsAfterFilterHorizontal = 0;

  @computed
  double get filterWidgetsColumnHeight {
    if (isFilterWidgetsBreakable(numberOfColumns, numberOfColumnsAfterFilterHorizontal)) {
      if (availableFilterList.length % 2 == 0) {
        return availableFilterList.length / 2;
      } else {
        return ((availableFilterList.length / 2).truncate() + 1).toDouble();
      }
    } else {
      return availableFilterList.length.toDouble();
    }
  }
}

Future<GnomeInfoStore> judoSelectGardenerInfoCreateGardenOperationInputGnomeDialog(
    {@required BuildContext context,
    GardenerInfoCreateGardenOperationInputPageStore pageStore,
    GardenPlanStore ownerStore,
    bool dialogTypeAdder = false,
    GardenerInfoCreateGardenOperationInputConfig pageConfig}) async {}
