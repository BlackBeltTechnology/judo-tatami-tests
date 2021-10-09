
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTransientRange::Actor
// Container: default

part of actor.ui.pages.actor.windows.update;


class ActorWindowsUpdatePageStore extends _ActorWindowsUpdatePageStore with _$ActorWindowsUpdatePageStore {}

abstract class _ActorWindowsUpdatePageStore with Store {
    ActorRepository _actorRepository = locator<ActorRepository>();
    final tableService = locator<TableService>();

    PageState pageState = PageState();
        LoadingState decorateLoadingState;

        LoadingState backActionLoadingState;
        LoadingState saveEditActionLoadingState;

    _ActorWindowsUpdatePageStore(){
            decorateLoadingState = LoadingState(pageState.setDisabledByLoading);
        
            backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
            saveEditActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    }

    @action
    void initSortAggregatedLists() {
    }

    @observable
    String errorMessage;

    @observable
    WindowStore targetStore;

    @observable
    ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
        'city' : ErrorMessage(),
        'sum' : ErrorMessage(),
    }.asObservable();

    @action
    Future<void> refreshWindow(WindowStore targetStore) async {
        try {
            errorMessage = null;
            targetStore.updateWith(await _actorRepository.testTransientRangeWindowGetByIdentifier(targetStore));
        } on ApiException catch (error) {
            errorMessage = "Could not refresh TestTransientRange::Window";
            throw error;
        }
    }

    @action
    Future<WindowStore> validate(WindowStore targetStore) async {
            try {
            errorMessage = null;
            return await _actorRepository.testTransientRangeWindowValidateForUpdate(targetStore);
        } on ApiException catch (error) {
            errorMessage = "Could not validate TestTransientRange::Window";
            throw error;
        }
    }



}



class ActorWindowsUpdatePage extends StatefulWidget {
    static const String title = 'View';


    final WindowStore targetStore;

    const ActorWindowsUpdatePage({Key key, @required this.targetStore }) : super(key: key);

    @override
    State<StatefulWidget> createState() =>
        _ActorWindowsUpdatePageState(targetStore: targetStore);
}

class _ActorWindowsUpdatePageState extends State<ActorWindowsUpdatePage> {

    final WindowStore targetStore;

    final tableService = locator<TableService>();
    final ActorWindowsUpdatePageStore pageStore = ActorWindowsUpdatePageStore();
    final ActorWindowsUpdateConfig pageConfig = ActorWindowsUpdateConfig();
    ActorWindowsUpdatePageActions pageActions;

    _ActorWindowsUpdatePageState({@required this.targetStore}) {
        pageStore.targetStore = targetStore;



        final navigation = locator<NavigationState>();
        pageActions = ActorWindowsUpdatePageActions(navigation, targetStore, pageStore, pageConfig);

        pageStore.initSortAggregatedLists();

        SchedulerBinding.instance.addPostFrameCallback((_) {
            navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorWindowsUpdatePage.title) + ' - ${targetStore.city }');
            navigation.setCurrentPageActions(pageActions);
        });
    }
        

    var inputWidgetKeyMap = {
        'city' : GlobalKey(),
        'sum' : GlobalKey(),
    };

    @override
    Widget build(BuildContext context) {

        LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
            if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
                return getActorWindowsUpdateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
            }
            if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
                return getActorWindowsUpdateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
            }
            if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
                return getActorWindowsUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
            }
            return getActorWindowsUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
        });

            return layout;
    }
}
