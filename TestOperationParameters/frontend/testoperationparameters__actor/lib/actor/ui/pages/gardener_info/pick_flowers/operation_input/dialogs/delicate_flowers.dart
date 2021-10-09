//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #dialogFactoryExpressionForTables(#application.tables)
// Path expression: #dialogPath(#self.pageDefinition,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/select_dialog.dart.hbs
// Application: TestOperationParameters::Actor
// Page: TestOperationParameters::GardenerInfo.pickFlowers#Input
// Table: delicateFlowers

part of actor.ui.pages.gardener_info.pick_flowers.operation_input;

class GardenerInfoPickFlowersOperationInputDelicateFlowersDialogStore extends _GardenerInfoPickFlowersOperationInputDelicateFlowersDialogStore
    with _$GardenerInfoPickFlowersOperationInputDelicateFlowersDialogStore {}

abstract class _GardenerInfoPickFlowersOperationInputDelicateFlowersDialogStore with Store {
  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'type', attributeLabel: 'type', filterType: FilterType.enumeration, enumValues: TypesFlowerType.values),
    FilterStore(attributeName: 'colour', attributeLabel: 'colour', filterType: FilterType.string),
  ];

  String mask = '{type,colour}';

  int tableQueryLimit = (3.0 - 2).round() < 5 ? 5 : (3.0 - 2).round();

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

Future<List<FlowerInfoStore>> judoSelectGardenerInfoPickFlowersOperationInputDelicateFlowersDialog(
    {@required BuildContext context,
    GardenerInfoPickFlowersOperationInputPageStore pageStore,
    GardenInfoStore ownerStore,
    bool dialogTypeAdder = false,
    GardenerInfoPickFlowersOperationInputConfig pageConfig}) async {}
