//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTransientFields::Actor
// Container: default

part of actor.ui.pages.confirmation_request.funding.view;

class ConfirmationRequestFundingViewPageStore extends _ConfirmationRequestFundingViewPageStore with _$ConfirmationRequestFundingViewPageStore {}

abstract class _ConfirmationRequestFundingViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _ConfirmationRequestFundingViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  FundingStore targetStore;

//OPERATIONS
}

class ConfirmationRequestFundingViewPage extends StatefulWidget {
  static const String title = 'View';

  final FundingStore targetStore;
  final ConfirmationRequestStore ownerStore;

  const ConfirmationRequestFundingViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ConfirmationRequestFundingViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _ConfirmationRequestFundingViewPageState extends State<ConfirmationRequestFundingViewPage> {
  FundingStore targetStore;
  final ConfirmationRequestStore ownerStore;

  final ConfirmationRequestFundingViewPageStore pageStore = ConfirmationRequestFundingViewPageStore();
  final ConfirmationRequestFundingViewConfig pageConfig = ConfirmationRequestFundingViewConfig();
  ConfirmationRequestFundingViewPageActions pageActions;

  _ConfirmationRequestFundingViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getConfirmationRequestFundingViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getConfirmationRequestFundingViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getConfirmationRequestFundingViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getConfirmationRequestFundingViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
