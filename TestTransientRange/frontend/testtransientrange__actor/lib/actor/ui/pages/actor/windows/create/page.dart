
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTransientRange::Actor
// Container: default

part of actor.ui.pages.actor.windows.create;


class ActorWindowsCreatePageStore extends _ActorWindowsCreatePageStore with _$ActorWindowsCreatePageStore {}

abstract class _ActorWindowsCreatePageStore with Store {
    ActorRepository _actorRepository = locator<ActorRepository>();
    final tableService = locator<TableService>();

    PageState pageState = PageState();

        LoadingState backActionLoadingState;
        LoadingState saveCreateActionLoadingState;

    _ActorWindowsCreatePageStore(){
        
            backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
            saveCreateActionLoadingState = LoadingState(pageState.setDisabledByLoading);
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
    Future<WindowStore> getDefaults() async {
        try {
            return await _actorRepository.testTransientRangeWindowDefault();
        } on ApiException catch (error) {
            errorMessage = "Could not load default values";
            throw error;
        }
    }

    @action
    Future<WindowStore> validate(WindowStore targetStore) async {
        try {
            errorMessage = null;
            return await _actorRepository.testTransientRangeActorWindowsValidateForCreate(targetStore);
        } on ApiException catch (error) {
            errorMessage = "Could not validate windows";
            throw error;
        }
    }



}



class ActorWindowsCreatePage extends StatefulWidget {
    static const String title = 'Form - Window';



    const ActorWindowsCreatePage({ Key key }) : super(key: key);

    @override
    _ActorWindowsCreatePageState createState() => _ActorWindowsCreatePageState();
}

class _ActorWindowsCreatePageState extends State<ActorWindowsCreatePage> {

    final WindowStore targetStore = WindowStore();

    final tableService = locator<TableService>();
    final ActorWindowsCreatePageStore pageStore = ActorWindowsCreatePageStore();
    final ActorWindowsCreateConfig pageConfig = ActorWindowsCreateConfig();
    ActorWindowsCreatePageActions pageActions;

        Future<WindowStore> futureTemplate;

        @override
        void initState() {
            super.initState();
            futureTemplate = pageStore.getDefaults();
        }


    _ActorWindowsCreatePageState() {
        pageStore.targetStore = targetStore;


        final navigation = locator<NavigationState>();
        pageActions = ActorWindowsCreatePageActions(navigation, targetStore,  pageStore, pageConfig);
        SchedulerBinding.instance.addPostFrameCallback((_) {
            navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorWindowsCreatePage.title));
            navigation.setCurrentPageActions(pageActions);});
    }
    

    var inputWidgetKeyMap = {
        'city' : GlobalKey(),
        'sum' : GlobalKey(),
    };

    @override
    Widget build(BuildContext context) {

        LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
            if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
                return getActorWindowsCreateMobilePage(context, targetStore, pageStore
                    , pageConfig, inputWidgetKeyMap);
            }
            if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
                return getActorWindowsCreateTabletPage(context, targetStore, pageStore
                    , pageConfig, inputWidgetKeyMap);
            }
            if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
                return getActorWindowsCreateDesktopPage(context, targetStore, pageStore
                    , pageConfig, inputWidgetKeyMap);
            }
            return getActorWindowsCreateDesktopPage(context, targetStore, pageStore
                , pageConfig, inputWidgetKeyMap);
        });

            return FutureBuilder<WindowStore>(
                future: futureTemplate,
                builder: (context, snapshot) {
                    if (snapshot.hasError) {
                        return Text("${snapshot.error}");
                    } else if (snapshot.hasData) {
                        targetStore.updateWith(snapshot.data);
                        return layout;
                    }
                return Column(
                    children: [
                        JudoLoadingProgress()
                    ]
                );
                },
            );
    }
}
