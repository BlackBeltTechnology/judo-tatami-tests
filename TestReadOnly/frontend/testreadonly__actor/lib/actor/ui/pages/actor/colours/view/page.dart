//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestReadOnly::Actor
// Container: default

part of actor.ui.pages.actor.colours.view;

class ActorColoursViewPageStore extends _ActorColoursViewPageStore with _$ActorColoursViewPageStore {}

abstract class _ActorColoursViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _ActorColoursViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    deleteActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    editActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  ColourInfoStore targetStore;

  @action
  Future<void> refreshColourInfo(ColourInfoStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testReadOnlyColourInfoGetByIdentifier(
        targetStore,
        mask: '{name,red,green,blue}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestReadOnly::ColourInfo";
      throw error;
    }
  }

  @action
  Future<void> updateColourInfo(ColourInfoStore newTargetStore, ColourInfoStore oldTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testReadOnlyColourInfoUpdate(newTargetStore);
      await refreshColourInfo(oldTargetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update TestReadOnly::ColourInfo";
      throw error;
    }
  }

  @action
  Future<void> deleteColourInfo(ColourInfoStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testReadOnlyColourInfoDelete(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete colours";
      throw error;
    }
  }

  // DoorInfo embedded table order

  @observable
  int doorInfoSortColumnIndex;

  @observable
  String doorInfoSortColumnName;

  @observable
  bool doorInfoSortAsc;

  @observable
  Comparator doorInfoSortCompare;

  @action
  void doorInfoSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, ColourInfoStore store) {
    if (doorInfoSortColumnIndex != sortColumnIndex) {
      doorInfoSortAsc = true;
    } else {
      doorInfoSortAsc = !doorInfoSortAsc;
    }
    doorInfoSortColumnIndex = sortColumnIndex;
    doorInfoSortColumnName = sortColumnName;
    doorInfoSortCompare = sortCompare;

    tableService.storeSorting(
      'TestReadOnlyActorColoursViewDoorInfo',
      sortColumnIndex: doorInfoSortColumnIndex,
      sortColumnName: doorInfoSortColumnName,
      sortAsc: doorInfoSortAsc,
    );

    store.doorInfo.sort(sortCompare);
  }

//OPERATIONS
}

class ActorColoursViewPage extends StatefulWidget {
  static const String title = 'View';

  final String idParam;

  const ActorColoursViewPage({Key key, @PathParam('id') this.idParam}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorColoursViewPageState(idParam: idParam);
}

class _ActorColoursViewPageState extends State<ActorColoursViewPage> {
  final String idParam;
  ColourInfoStore targetStore;

  final tableService = locator<TableService>();
  final ActorColoursViewPageStore pageStore = ActorColoursViewPageStore();
  final ActorColoursViewConfig pageConfig = ActorColoursViewConfig();
  ActorColoursViewPageActions pageActions;

  _ActorColoursViewPageState({this.idParam}) {
    final navigation = locator<NavigationState>();

    targetStore = ColourInfoStore();
    targetStore.internal__signedIdentifier = idParam;
    pageStore.targetStore = targetStore;
    pageActions = ActorColoursViewPageActions(navigation, targetStore, pageStore, pageConfig);
    pageStore.refreshColourInfo(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorColoursViewPage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorColoursViewMobilePage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorColoursViewTabletPage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorColoursViewDesktopPage(context, targetStore, pageStore, pageConfig);
      }
      return getActorColoursViewDesktopPage(context, targetStore, pageStore, pageConfig);
    });

    return layout;
  }
}
