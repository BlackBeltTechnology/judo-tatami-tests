//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTemplateRefactor::Actor
// Container: default

part of actor.ui.pages.actor.dentists.update;

class ActorDentistsUpdatePageStore extends _ActorDentistsUpdatePageStore with _$ActorDentistsUpdatePageStore {}

abstract class _ActorDentistsUpdatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveEditActionLoadingState;

  _ActorDentistsUpdatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveEditActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {
    if (targetStore.shops != null)
      targetStore.shops.sort(ActorDentistsUpdatePageStoreSortComparator.getShopsSortComparator(shopsSortColumnIndex, shopsSortAsc));
    if (targetStore.shopsStrangeNameRelation != null)
      targetStore.shopsStrangeNameRelation.sort(ActorDentistsUpdatePageStoreSortComparator.getShopsStrangeNameRelationSortComparator(
          shopsStrangeNameRelationSortColumnIndex, shopsStrangeNameRelationSortAsc));
  }

  @observable
  String errorMessage;

  @observable
  DentistStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'name': ErrorMessage(),
    'shops': ErrorMessage(),
    'shopsStrangeNameRelation': ErrorMessage(),
  }.asObservable();

  @action
  Future<void> refreshDentist(DentistStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testTemplateRefactorDentistGetByIdentifier(targetStore));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestTemplateRefactor::Dentist";
      throw error;
    }
  }

  @action
  Future<DentistStore> validate(DentistStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testTemplateRefactorDentistValidateForUpdate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate TestTemplateRefactor::Dentist";
      throw error;
    }
  }

  @observable
  int shopsQueryLimit = (3.0 - 2).round();

  // Shops embedded table paging

  @computed
  int get shopsTableItemsRangeStart => shopsTablePageNumber * shopsQueryLimit + 1;

  @computed
  int get shopsTableItemsRangeEnd => shopsTableItemsRangeStart - 1 + shopsTablePagingList.length;

  @observable
  int shopsTablePageNumber = 0;

  @computed
  bool get shopsTablePreviousEnable => shopsTablePageNumber > 0;

  @computed
  bool get shopsTableNextEnable => (shopsTablePageNumber * shopsQueryLimit + shopsQueryLimit) < targetStore.shops.length;

  @action
  void shopsTableNextPage() {
    if (shopsTableNextEnable) {
      shopsTablePageNumber++;
    }
  }

  @action
  void shopsTablePreviousPage() {
    if (shopsTablePreviousEnable) {
      shopsTablePageNumber--;
    }
  }

  @computed
  List<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore> get shopsTablePagingList {
    int subListStart = shopsTablePageNumber * shopsQueryLimit;
    int subListEnd;
    if (shopsTableNextEnable) {
      subListEnd = subListStart + shopsQueryLimit;
    } else {
      subListEnd = targetStore.shops.length;
    }
    return targetStore.shops.sublist(subListStart, subListEnd);
  }

  // Shops range actions

  @observable
  ObservableFuture dentistShopsStoreRangeFuture;

  @observable
  int shopsSortColumnIndexRange;

  @observable
  String shopsSortColumnNameRange;

  @observable
  bool shopsSortAscRange;

  @observable
  List<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore> shopsStoreRangeList =
      ObservableList<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore>();

  @computed
  int get shopsTableForRangeItemsRangeStart => nextPageCounterForShopsRange * shopsQueryLimit + 1;

  @computed
  int get shopsTableForRangeItemsRangeEnd => shopsTableForRangeItemsRangeStart - 1 + shopsStoreRangeList.length;

  @computed
  bool get nextButtonEnableForShopsRange => shopsStoreRangeList.length == shopsQueryLimit && !nextPageIsEmptyForShopsRange;

  @observable
  int nextPageCounterForShopsRange = 0;

  @computed
  bool get previousButtonEnableForShopsRange => nextPageCounterForShopsRange > 0;

  @observable
  bool nextPageIsEmptyForShopsRange = false;

  @action
  void shopsSetSortRange(DentistStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    if (shopsSortColumnIndexRange != sortColumnIndex) {
      shopsSortAscRange = true;
    } else {
      shopsSortAscRange = !shopsSortAscRange;
    }

    shopsSortColumnIndexRange = sortColumnIndex;
    shopsSortColumnNameRange = sortColumnName;

    tableService.storeSorting(
      'TestTemplateRefactorActorDentistsEditShopsRange',
      sortColumnIndex: shopsSortColumnIndexRange,
      sortColumnName: shopsSortColumnNameRange,
      sortAsc: shopsSortAscRange,
    );

    getRangeForShops(ownerStore, filterStoreList: filterStoreList, mask: mask).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @action
  Future<List<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore>> getRangeForShops(DentistStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) async {
    try {
      errorMessage = null;

      if (isNext == null) {
        nextPageCounterForShopsRange = 0;
      }

      dentistShopsStoreRangeFuture = ObservableFuture(_actorRepository.testTemplateRefactorDentistRangeOfShopsToUpdate(
        ownerStore,
        sortColumn: shopsSortColumnNameRange,
        sortAscending: shopsSortAscRange,
        queryLimit: queryLimit ?? shopsQueryLimit,
        filterStoreList: filterStoreList,
        mask: mask,
        lastItem: isNext != null ? (isNext ? shopsStoreRangeList.last : shopsStoreRangeList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore> nextItemsList = await dentistShopsStoreRangeFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmptyForShopsRange = true;
        return shopsStoreRangeList;
      }

      nextPageIsEmptyForShopsRange = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounterForShopsRange++;
        } else {
          nextPageCounterForShopsRange--;
        }
      }

      shopsStoreRangeList.clear();
      shopsStoreRangeList.addAll(nextItemsList);
      return shopsStoreRangeList;
    } on ApiException catch (error) {
      errorMessage = "Could not get range of shops";
      throw error;
    }
  }

  @observable
  int shopsStrangeNameRelationQueryLimit = (3.0 - 2).round();

  // ShopsStrangeNameRelation embedded table paging

  @computed
  int get shopsStrangeNameRelationTableItemsRangeStart => shopsStrangeNameRelationTablePageNumber * shopsStrangeNameRelationQueryLimit + 1;

  @computed
  int get shopsStrangeNameRelationTableItemsRangeEnd => shopsStrangeNameRelationTableItemsRangeStart - 1 + shopsStrangeNameRelationTablePagingList.length;

  @observable
  int shopsStrangeNameRelationTablePageNumber = 0;

  @computed
  bool get shopsStrangeNameRelationTablePreviousEnable => shopsStrangeNameRelationTablePageNumber > 0;

  @computed
  bool get shopsStrangeNameRelationTableNextEnable =>
      (shopsStrangeNameRelationTablePageNumber * shopsStrangeNameRelationQueryLimit + shopsStrangeNameRelationQueryLimit) <
      targetStore.shopsStrangeNameRelation.length;

  @action
  void shopsStrangeNameRelationTableNextPage() {
    if (shopsStrangeNameRelationTableNextEnable) {
      shopsStrangeNameRelationTablePageNumber++;
    }
  }

  @action
  void shopsStrangeNameRelationTablePreviousPage() {
    if (shopsStrangeNameRelationTablePreviousEnable) {
      shopsStrangeNameRelationTablePageNumber--;
    }
  }

  @computed
  List<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore> get shopsStrangeNameRelationTablePagingList {
    int subListStart = shopsStrangeNameRelationTablePageNumber * shopsStrangeNameRelationQueryLimit;
    int subListEnd;
    if (shopsStrangeNameRelationTableNextEnable) {
      subListEnd = subListStart + shopsStrangeNameRelationQueryLimit;
    } else {
      subListEnd = targetStore.shopsStrangeNameRelation.length;
    }
    return targetStore.shopsStrangeNameRelation.sublist(subListStart, subListEnd);
  }

  // ShopsStrangeNameRelation range actions

  @observable
  ObservableFuture dentistShopsStrangeNameRelationStoreRangeFuture;

  @observable
  int shopsStrangeNameRelationSortColumnIndexRange;

  @observable
  String shopsStrangeNameRelationSortColumnNameRange;

  @observable
  bool shopsStrangeNameRelationSortAscRange;

  @observable
  List<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore> shopsStrangeNameRelationStoreRangeList =
      ObservableList<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore>();

  @computed
  int get shopsStrangeNameRelationTableForRangeItemsRangeStart => nextPageCounterForShopsStrangeNameRelationRange * shopsStrangeNameRelationQueryLimit + 1;

  @computed
  int get shopsStrangeNameRelationTableForRangeItemsRangeEnd =>
      shopsStrangeNameRelationTableForRangeItemsRangeStart - 1 + shopsStrangeNameRelationStoreRangeList.length;

  @computed
  bool get nextButtonEnableForShopsStrangeNameRelationRange =>
      shopsStrangeNameRelationStoreRangeList.length == shopsStrangeNameRelationQueryLimit && !nextPageIsEmptyForShopsStrangeNameRelationRange;

  @observable
  int nextPageCounterForShopsStrangeNameRelationRange = 0;

  @computed
  bool get previousButtonEnableForShopsStrangeNameRelationRange => nextPageCounterForShopsStrangeNameRelationRange > 0;

  @observable
  bool nextPageIsEmptyForShopsStrangeNameRelationRange = false;

  @action
  void shopsStrangeNameRelationSetSortRange(DentistStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    if (shopsStrangeNameRelationSortColumnIndexRange != sortColumnIndex) {
      shopsStrangeNameRelationSortAscRange = true;
    } else {
      shopsStrangeNameRelationSortAscRange = !shopsStrangeNameRelationSortAscRange;
    }

    shopsStrangeNameRelationSortColumnIndexRange = sortColumnIndex;
    shopsStrangeNameRelationSortColumnNameRange = sortColumnName;

    tableService.storeSorting(
      'TestTemplateRefactorActorDentistsEditShopsStrangeNameRelationRange',
      sortColumnIndex: shopsStrangeNameRelationSortColumnIndexRange,
      sortColumnName: shopsStrangeNameRelationSortColumnNameRange,
      sortAsc: shopsStrangeNameRelationSortAscRange,
    );

    getRangeForShopsStrangeNameRelation(ownerStore, filterStoreList: filterStoreList, mask: mask)
        .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @action
  Future<List<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore>> getRangeForShopsStrangeNameRelation(DentistStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) async {
    try {
      errorMessage = null;

      if (isNext == null) {
        nextPageCounterForShopsStrangeNameRelationRange = 0;
      }

      dentistShopsStrangeNameRelationStoreRangeFuture = ObservableFuture(_actorRepository.testTemplateRefactorDentistRangeOfShopsStrangeNameRelationToUpdate(
        ownerStore,
        sortColumn: shopsStrangeNameRelationSortColumnNameRange,
        sortAscending: shopsStrangeNameRelationSortAscRange,
        queryLimit: queryLimit ?? shopsStrangeNameRelationQueryLimit,
        filterStoreList: filterStoreList,
        mask: mask,
        lastItem: isNext != null ? (isNext ? shopsStrangeNameRelationStoreRangeList.last : shopsStrangeNameRelationStoreRangeList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore> nextItemsList = await dentistShopsStrangeNameRelationStoreRangeFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmptyForShopsStrangeNameRelationRange = true;
        return shopsStrangeNameRelationStoreRangeList;
      }

      nextPageIsEmptyForShopsStrangeNameRelationRange = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounterForShopsStrangeNameRelationRange++;
        } else {
          nextPageCounterForShopsStrangeNameRelationRange--;
        }
      }

      shopsStrangeNameRelationStoreRangeList.clear();
      shopsStrangeNameRelationStoreRangeList.addAll(nextItemsList);
      return shopsStrangeNameRelationStoreRangeList;
    } on ApiException catch (error) {
      errorMessage = "Could not get range of shops_strange_NameRelation";
      throw error;
    }
  }

  // Shops embedded table order

  @observable
  int shopsSortColumnIndex;

  @observable
  String shopsSortColumnName;

  @observable
  bool shopsSortAsc;

  @observable
  Comparator shopsSortCompare;

  @action
  void shopsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, DentistStore store) {
    if (shopsSortColumnIndex != sortColumnIndex) {
      shopsSortAsc = true;
    } else {
      shopsSortAsc = !shopsSortAsc;
    }
    shopsSortColumnIndex = sortColumnIndex;
    shopsSortColumnName = sortColumnName;
    shopsSortCompare = sortCompare;

    tableService.storeSorting(
      'TestTemplateRefactorActorDentistsEditShops',
      sortColumnIndex: shopsSortColumnIndex,
      sortColumnName: shopsSortColumnName,
      sortAsc: shopsSortAsc,
    );

    store.shops.sort(sortCompare);
  }

  // Shops aggregation actions

  @observable
  ObservableFuture dentistShopsStoreFuture;

  @action
  Future<List<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore>> addShops(
      DentistStore ownerStore, List<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore> selectedStore) async {
    try {
      ownerStore.shops.addAll(selectedStore);
      return ownerStore.shops;
    } on ApiException catch (error) {
      errorMessage = "Could not add shops";
      throw error;
    }
  }

  @action
  Future<void> removeShops(DentistStore ownerStore, StrangePackageNameShopsServicesMedicalServicesDentalClinicStore selectedStore) async {
    try {
      errorMessage = null;
      ownerStore.shops.remove(selectedStore);
    } on ApiException catch (error) {
      errorMessage = "Could not remove shops";
      throw error;
    }
  }

  @action
  Future<void> setShops(DentistStore ownerStore, List<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore> selectedStore) async {
    try {
      ownerStore.shops = selectedStore.asObservable();
    } on ApiException catch (error) {
      errorMessage = "Could not set shops";
      throw error;
    }
  }

  // ShopsStrangeNameRelation embedded table order

  @observable
  int shopsStrangeNameRelationSortColumnIndex;

  @observable
  String shopsStrangeNameRelationSortColumnName;

  @observable
  bool shopsStrangeNameRelationSortAsc;

  @observable
  Comparator shopsStrangeNameRelationSortCompare;

  @action
  void shopsStrangeNameRelationSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, DentistStore store) {
    if (shopsStrangeNameRelationSortColumnIndex != sortColumnIndex) {
      shopsStrangeNameRelationSortAsc = true;
    } else {
      shopsStrangeNameRelationSortAsc = !shopsStrangeNameRelationSortAsc;
    }
    shopsStrangeNameRelationSortColumnIndex = sortColumnIndex;
    shopsStrangeNameRelationSortColumnName = sortColumnName;
    shopsStrangeNameRelationSortCompare = sortCompare;

    tableService.storeSorting(
      'TestTemplateRefactorActorDentistsEditShopsStrangeNameRelation',
      sortColumnIndex: shopsStrangeNameRelationSortColumnIndex,
      sortColumnName: shopsStrangeNameRelationSortColumnName,
      sortAsc: shopsStrangeNameRelationSortAsc,
    );

    store.shopsStrangeNameRelation.sort(sortCompare);
  }

  // ShopsStrangeNameRelation aggregation actions

  @observable
  ObservableFuture dentistShopsStrangeNameRelationStoreFuture;

  @action
  Future<List<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore>> addShopsStrangeNameRelation(
      DentistStore ownerStore, List<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore> selectedStore) async {
    try {
      ownerStore.shopsStrangeNameRelation.addAll(selectedStore);
      return ownerStore.shopsStrangeNameRelation;
    } on ApiException catch (error) {
      errorMessage = "Could not add shops_strange_NameRelation";
      throw error;
    }
  }

  @action
  Future<void> removeShopsStrangeNameRelation(DentistStore ownerStore, StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore selectedStore) async {
    try {
      errorMessage = null;
      ownerStore.shopsStrangeNameRelation.remove(selectedStore);
    } on ApiException catch (error) {
      errorMessage = "Could not remove shops_strange_NameRelation";
      throw error;
    }
  }

  @action
  Future<void> setShopsStrangeNameRelation(
      DentistStore ownerStore, List<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore> selectedStore) async {
    try {
      ownerStore.shopsStrangeNameRelation = selectedStore.asObservable();
    } on ApiException catch (error) {
      errorMessage = "Could not set shops_strange_NameRelation";
      throw error;
    }
  }
}

class ActorDentistsUpdatePage extends StatefulWidget {
  static const String title = 'View';

  final DentistStore targetStore;

  const ActorDentistsUpdatePage({Key key, @required this.targetStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorDentistsUpdatePageState(targetStore: targetStore);
}

class _ActorDentistsUpdatePageState extends State<ActorDentistsUpdatePage> {
  final DentistStore targetStore;

  final tableService = locator<TableService>();
  final ActorDentistsUpdatePageStore pageStore = ActorDentistsUpdatePageStore();
  final ActorDentistsUpdateConfig pageConfig = ActorDentistsUpdateConfig();
  ActorDentistsUpdatePageActions pageActions;

  _ActorDentistsUpdatePageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    /// Rangeable (table) sorting variables init with default values
    SortSettings shopsTableRangeSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestTemplateRefactorActorDentistsEditShopsRange',
      sortColumnIndex: pageConfig.shopsTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.shopsTableConfig.sortColumnName,
      sortAsc: pageConfig.shopsTableConfig.sortAsc,
    );

    pageStore.shopsSortColumnIndexRange = shopsTableRangeSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.shopsSortColumnNameRange = shopsTableRangeSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.shopsSortAscRange = shopsTableRangeSortSettings.sortAsc;

    /// Rangeable (table) sorting variables init with default values
    SortSettings shopsStrangeNameRelationTableRangeSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestTemplateRefactorActorDentistsEditShopsStrangeNameRelationRange',
      sortColumnIndex: pageConfig.shopsStrangeNameRelationTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.shopsStrangeNameRelationTableConfig.sortColumnName,
      sortAsc: pageConfig.shopsStrangeNameRelationTableConfig.sortAsc,
    );

    pageStore.shopsStrangeNameRelationSortColumnIndexRange = shopsStrangeNameRelationTableRangeSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.shopsStrangeNameRelationSortColumnNameRange = shopsStrangeNameRelationTableRangeSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.shopsStrangeNameRelationSortAscRange = shopsStrangeNameRelationTableRangeSortSettings.sortAsc;

    /// Aggregate table sorting variables init with default values
    SortSettings shopsSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestTemplateRefactorActorDentistsEditShops',
      sortColumnIndex: pageConfig.shopsTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.shopsTableConfig.sortColumnName,
      sortAsc: pageConfig.shopsTableConfig.sortAsc,
    );

    pageStore.shopsSortColumnIndex = shopsSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.shopsSortColumnName = shopsSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.shopsSortAsc = shopsSortSettings.sortAsc; // TODO: JNG-2716
    /// Aggregate table sorting variables init with default values
    SortSettings shopsStrangeNameRelationSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestTemplateRefactorActorDentistsEditShopsStrangeNameRelation',
      sortColumnIndex: pageConfig.shopsStrangeNameRelationTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.shopsStrangeNameRelationTableConfig.sortColumnName,
      sortAsc: pageConfig.shopsStrangeNameRelationTableConfig.sortAsc,
    );

    pageStore.shopsStrangeNameRelationSortColumnIndex = shopsStrangeNameRelationSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.shopsStrangeNameRelationSortColumnName = shopsStrangeNameRelationSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.shopsStrangeNameRelationSortAsc = shopsStrangeNameRelationSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = ActorDentistsUpdatePageActions(navigation, targetStore, pageStore, pageConfig);

    pageStore.initSortAggregatedLists();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorDentistsUpdatePage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
    });
  }

  var inputWidgetKeyMap = {
    'name': GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorDentistsUpdateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorDentistsUpdateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorDentistsUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getActorDentistsUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return layout;
  }
}
