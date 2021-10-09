
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #dialogFactoryExpressionForTables(#application.tables)
// Path expression: #dialogPath(#self.pageDefinition,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/select_dialog.dart.hbs
// Application: TestTransientRange::Actor
// Page: TestTransientRange::Window.decorate#Input
// Table: fruits

part of actor.ui.pages.window.decorate.operation_input;

class WindowDecorateOperationInputFruitsDialogStore extends _WindowDecorateOperationInputFruitsDialogStore with _$WindowDecorateOperationInputFruitsDialogStore {}

abstract class _WindowDecorateOperationInputFruitsDialogStore with Store {

    final List<FilterStore> selectableFilters = [
        FilterStore(attributeName: 'type', attributeLabel: 'type', filterType: FilterType.string),
        FilterStore(attributeName: 'quantity', attributeLabel: 'quantity', filterType: FilterType.numeric),
    ];

    String mask = '{type,quantity}';

    int tableQueryLimit = (3.0-2).round() < 5 ? 5 : (3.0-2).round();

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
    int numberOfColumnsAfterFilterHorizontal= 0;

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

Future<List<FruitInfoStore>> judoSelectWindowDecorateOperationInputFruitsDialog({@required BuildContext context, WindowDecorateOperationInputPageStore pageStore, WallShelfStore ownerStore, bool dialogTypeAdder = false, WindowDecorateOperationInputConfig pageConfig }) async {
}
