
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTransientRange::Actor
// Container: default

part of actor.ui.pages.actor.windows.view;


class ActorWindowsViewPageStore extends _ActorWindowsViewPageStore with _$ActorWindowsViewPageStore {}

abstract class _ActorWindowsViewPageStore with Store {
    ActorRepository _actorRepository = locator<ActorRepository>();
    final tableService = locator<TableService>();

    PageState pageState = PageState();
        LoadingState decorateLoadingState;

        LoadingState backActionLoadingState;
        LoadingState refreshActionLoadingState;
        LoadingState deleteActionLoadingState;
        LoadingState editActionLoadingState;

    _ActorWindowsViewPageStore(){
            decorateLoadingState = LoadingState(pageState.setDisabledByLoading);
        
            backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
            refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
            deleteActionLoadingState = LoadingState(pageState.setDisabledByLoading);
            editActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    }

    @action
    void initSortAggregatedLists() {
    }

    @observable
    String errorMessage;

    @observable
    WindowStore targetStore;


        @action
        Future<void> refreshWindow(WindowStore targetStore) async {
            try {
                errorMessage = null;
                targetStore.updateWith(await _actorRepository.testTransientRangeWindowGetByIdentifier(
                    targetStore,
                    mask: '{city,sum}',
                ));
        
            } on ApiException catch (error) {
                errorMessage = "Could not refresh TestTransientRange::Window";
                throw error;
            }
        }

        @action
        Future<void> updateWindow(WindowStore newTargetStore, WindowStore oldTargetStore) async {
            try {
                errorMessage = null;
                await _actorRepository.testTransientRangeWindowUpdate(newTargetStore);
                await refreshWindow(oldTargetStore);
            } on ApiException catch (error) {
                errorMessage = "Could not update TestTransientRange::Window";
                throw error;
            }
        }

        @action
        Future<void> deleteWindow(WindowStore targetStore) async {
            try {
                errorMessage = null;
                await _actorRepository.testTransientRangeWindowDelete(targetStore);
            } on ApiException catch (error) {
                errorMessage = "Could not delete windows";
                throw error;
            }
        }




//OPERATIONS
    @action
    Future<void> testTransientRangeWindowDecorate(WallShelfStore targetStore, WindowStore ownerStore) async {
        try {
            errorMessage = null;
            await _actorRepository.testTransientRangeWindowDecorate(targetStore, ownerStore);
        } on ApiException catch (error) {
            errorMessage = "Could not call operation decorate";
            throw error;
        }
    }
    @action
    Future<void> testTransientRangeWindowInit() async {
        try {
            errorMessage = null;
            await _actorRepository.testTransientRangeWindowInit();
        } on ApiException catch (error) {
            errorMessage = "Could not call operation init";
            throw error;
        }
    }
}



class ActorWindowsViewPage extends StatefulWidget {
    static const String title = 'View';


        final String idParam;
    
    const ActorWindowsViewPage({Key key, @PathParam('id') this.idParam }) : super(key: key);
    
    @override
    State<StatefulWidget> createState() => _ActorWindowsViewPageState(idParam: idParam);
}

class _ActorWindowsViewPageState extends State<ActorWindowsViewPage> {
        final String idParam;
        WindowStore targetStore;

    final tableService = locator<TableService>();
    final ActorWindowsViewPageStore pageStore = ActorWindowsViewPageStore();
    final ActorWindowsViewConfig pageConfig = ActorWindowsViewConfig();
    ActorWindowsViewPageActions pageActions;
    
    _ActorWindowsViewPageState({ this.idParam }){
        final navigation = locator<NavigationState>();


                targetStore = WindowStore();
                targetStore.internal__signedIdentifier = idParam;
            pageStore.targetStore = targetStore;
            pageActions = ActorWindowsViewPageActions(navigation, targetStore,  pageStore, pageConfig);
            pageStore
                .refreshWindow(targetStore)
                    .then((_) {
                        navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorWindowsViewPage.title) + ' - ${targetStore.city }');
                        navigation.setCurrentPageActions(pageActions);
                        pageStore.initSortAggregatedLists();
                    })
                    .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
    }
        


    @override
    Widget build(BuildContext context) {

        LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
            if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
                return getActorWindowsViewMobilePage(context, targetStore, pageStore
                    , pageConfig);
            }
            if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
                return getActorWindowsViewTabletPage(context, targetStore, pageStore
                    , pageConfig);
            }
            if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
                return getActorWindowsViewDesktopPage(context, targetStore, pageStore
                    , pageConfig);
            }
            return getActorWindowsViewDesktopPage(context, targetStore, pageStore
                , pageConfig);
        });

            return layout;
    }
}
