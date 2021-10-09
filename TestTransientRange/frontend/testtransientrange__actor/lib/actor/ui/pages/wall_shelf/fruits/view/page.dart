
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTransientRange::Actor
// Container: default

part of actor.ui.pages.wall_shelf.fruits.view;


class WallShelfFruitsViewPageStore extends _WallShelfFruitsViewPageStore with _$WallShelfFruitsViewPageStore {}

abstract class _WallShelfFruitsViewPageStore with Store {
    ActorRepository _actorRepository = locator<ActorRepository>();
    final tableService = locator<TableService>();

    PageState pageState = PageState();

        LoadingState backActionLoadingState;
        LoadingState refreshActionLoadingState;

    _WallShelfFruitsViewPageStore(){
        
            backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
            refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    }

    @action
    void initSortAggregatedLists() {
    }

    @observable
    String errorMessage;

    @observable
    FruitInfoStore targetStore;


        @action
        Future<void> refreshFruitInfo(FruitInfoStore targetStore) async {
            try {
                errorMessage = null;
                targetStore.updateWith(await _actorRepository.testTransientRangeFruitInfoGetByIdentifier(
                    targetStore,
                    mask: '{type,quantity}',
                ));
        
            } on ApiException catch (error) {
                errorMessage = "Could not refresh TestTransientRange::FruitInfo";
                throw error;
            }
        }






//OPERATIONS
}



class WallShelfFruitsViewPage extends StatefulWidget {
    static const String title = 'View';


        final FruitInfoStore targetStore;
        final WallShelfStore ownerStore;
    
    const WallShelfFruitsViewPage({Key key, @required this.targetStore, @required this.ownerStore }) : super(key: key);
    
    @override
    State<StatefulWidget> createState() => _WallShelfFruitsViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _WallShelfFruitsViewPageState extends State<WallShelfFruitsViewPage> {
        FruitInfoStore targetStore;
        final WallShelfStore ownerStore;

    final tableService = locator<TableService>();
    final WallShelfFruitsViewPageStore pageStore = WallShelfFruitsViewPageStore();
    final WallShelfFruitsViewConfig pageConfig = WallShelfFruitsViewConfig();
    WallShelfFruitsViewPageActions pageActions;
    
    _WallShelfFruitsViewPageState({ @required this.targetStore, @required this.ownerStore }){
        final navigation = locator<NavigationState>();


            pageStore.targetStore = targetStore;
            pageActions = WallShelfFruitsViewPageActions(navigation, targetStore, ownerStore,  pageStore, pageConfig);
            pageStore
                .refreshFruitInfo(targetStore)
                    .then((_) {
                        navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, WallShelfFruitsViewPage.title) + ' - ${targetStore.type }');
                        navigation.setCurrentPageActions(pageActions);
                        pageStore.initSortAggregatedLists();
                    })
                    .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
    }
        


    @override
    Widget build(BuildContext context) {

        LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
            if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
                return getWallShelfFruitsViewMobilePage(context, targetStore, ownerStore, pageStore
                    , pageConfig);
            }
            if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
                return getWallShelfFruitsViewTabletPage(context, targetStore, ownerStore, pageStore
                    , pageConfig);
            }
            if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
                return getWallShelfFruitsViewDesktopPage(context, targetStore, ownerStore, pageStore
                    , pageConfig);
            }
            return getWallShelfFruitsViewDesktopPage(context, targetStore, ownerStore, pageStore
                , pageConfig);
        });

            return layout;
    }
}
