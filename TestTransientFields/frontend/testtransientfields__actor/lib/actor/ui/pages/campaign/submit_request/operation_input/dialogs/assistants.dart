//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #dialogFactoryExpressionForTables(#application.tables)
// Path expression: #dialogPath(#self.pageDefinition,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/select_dialog.dart.hbs
// Application: TestTransientFields::Actor
// Page: TestTransientFields::Campaign.submitRequest#Input
// Table: assistants

part of actor.ui.pages.campaign.submit_request.operation_input;

class CampaignSubmitRequestOperationInputAssistantsDialogStore extends _CampaignSubmitRequestOperationInputAssistantsDialogStore
    with _$CampaignSubmitRequestOperationInputAssistantsDialogStore {}

abstract class _CampaignSubmitRequestOperationInputAssistantsDialogStore with Store {
  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'name', attributeLabel: 'Name', filterType: FilterType.string),
    FilterStore(attributeName: 'email', attributeLabel: 'Email', filterType: FilterType.string),
  ];

  // String mask = '{name,email}';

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

Future<List<ManagerStore>> judoSelectCampaignSubmitRequestOperationInputAssistantsDialog(
    {@required BuildContext context,
    CampaignSubmitRequestOperationInputPageStore pageStore,
    MessageStore ownerStore,
    bool dialogTypeAdder = false,
    CampaignSubmitRequestOperationInputConfig pageConfig}) async {}
