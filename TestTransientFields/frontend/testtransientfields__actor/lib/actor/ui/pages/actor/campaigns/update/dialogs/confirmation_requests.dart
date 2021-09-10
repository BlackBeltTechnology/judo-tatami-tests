//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #dialogFactoryExpressionForTables(#application.tables)
// Path expression: #dialogPath(#self.pageDefinition,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/select_dialog.dart.hbs
// Application: TestTransientFields::Actor
// Page: TestTransientFields::Actor.campaigns#Edit
// Table: confirmationRequests

part of actor.ui.pages.actor.campaigns.update;

class ActorCampaignsUpdateConfirmationRequestsDialogStore extends _ActorCampaignsUpdateConfirmationRequestsDialogStore
    with _$ActorCampaignsUpdateConfirmationRequestsDialogStore {}

abstract class _ActorCampaignsUpdateConfirmationRequestsDialogStore with Store {
  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'effectiveDate', attributeLabel: 'Effective Date', filterType: FilterType.date),
  ];

  // String mask = '{effectiveDate}';

  int tableQueryLimit = (10.0 - 2).round() < 5 ? 5 : (10.0 - 2).round();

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

Future<List<ConfirmationRequestStore>> judoSelectActorCampaignsUpdateConfirmationRequestsDialog(
    {@required BuildContext context,
    ActorCampaignsUpdatePageStore pageStore,
    CampaignStore ownerStore,
    bool dialogTypeAdder = false,
    ActorCampaignsUpdateConfig pageConfig}) async {}
