//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTransientFields::Actor
// Container: default

part of actor.ui.pages.message.manager.view;

class MessageManagerViewPageStore extends _MessageManagerViewPageStore with _$MessageManagerViewPageStore {}

abstract class _MessageManagerViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _MessageManagerViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  ManagerStore targetStore;

  @action
  Future<void> refreshManager(ManagerStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testTransientFieldsManagerGetByIdentifier(
        targetStore,
        // mask: '{name,email}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestTransientFields::Manager";
      throw error;
    }
  }

//OPERATIONS
}

class MessageManagerViewPage extends StatefulWidget {
  static const String title = 'View';

  final ManagerStore targetStore;
  final MessageStore ownerStore;

  const MessageManagerViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _MessageManagerViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _MessageManagerViewPageState extends State<MessageManagerViewPage> {
  ManagerStore targetStore;
  final MessageStore ownerStore;

  final MessageManagerViewPageStore pageStore = MessageManagerViewPageStore();
  final MessageManagerViewConfig pageConfig = MessageManagerViewConfig();
  MessageManagerViewPageActions pageActions;

  _MessageManagerViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = MessageManagerViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshManager(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, MessageManagerViewPage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getMessageManagerViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getMessageManagerViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getMessageManagerViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getMessageManagerViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
