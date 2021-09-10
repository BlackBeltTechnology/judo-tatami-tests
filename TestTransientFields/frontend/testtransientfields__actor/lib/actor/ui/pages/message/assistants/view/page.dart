//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTransientFields::Actor
// Container: default

part of actor.ui.pages.message.assistants.view;

class MessageAssistantsViewPageStore extends _MessageAssistantsViewPageStore with _$MessageAssistantsViewPageStore {}

abstract class _MessageAssistantsViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _MessageAssistantsViewPageStore() {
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

class MessageAssistantsViewPage extends StatefulWidget {
  static const String title = 'View';

  final ManagerStore targetStore;
  final MessageStore ownerStore;

  const MessageAssistantsViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _MessageAssistantsViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _MessageAssistantsViewPageState extends State<MessageAssistantsViewPage> {
  ManagerStore targetStore;
  final MessageStore ownerStore;

  final MessageAssistantsViewPageStore pageStore = MessageAssistantsViewPageStore();
  final MessageAssistantsViewConfig pageConfig = MessageAssistantsViewConfig();
  MessageAssistantsViewPageActions pageActions;

  _MessageAssistantsViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = MessageAssistantsViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshManager(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, MessageAssistantsViewPage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getMessageAssistantsViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getMessageAssistantsViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getMessageAssistantsViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getMessageAssistantsViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
