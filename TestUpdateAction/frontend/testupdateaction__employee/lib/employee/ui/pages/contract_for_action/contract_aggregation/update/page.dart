
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestUpdateAction::Employee
// Container: default

part of employee.ui.pages.contract_for_action.contract_aggregation.update;


class ContractForActionContractAggregationUpdatePageStore extends _ContractForActionContractAggregationUpdatePageStore with _$ContractForActionContractAggregationUpdatePageStore {}

abstract class _ContractForActionContractAggregationUpdatePageStore with Store {
    EmployeeRepository _actorRepository = locator<EmployeeRepository>();
    final tableService = locator<TableService>();

    PageState pageState = PageState();

        LoadingState backActionLoadingState;
        LoadingState saveEditActionLoadingState;

    _ContractForActionContractAggregationUpdatePageStore(){
        
            backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
            saveEditActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    }

    @action
    void initSortAggregatedLists() {
    }

    @observable
    String errorMessage;

    @observable
    ContractInfoStore targetStore;

    @observable
    ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
        'topic' : ErrorMessage(),
    }.asObservable();

    @action
    Future<void> refreshContractInfo(ContractInfoStore targetStore) async {
        try {
            errorMessage = null;
            targetStore.updateWith(await _actorRepository.testUpdateActionContractInfoGetByIdentifier(targetStore));
        } on ApiException catch (error) {
            errorMessage = "Could not refresh TestUpdateAction::ContractInfo";
            throw error;
        }
    }

    @action
    Future<ContractInfoStore> validate(ContractInfoStore targetStore) async {
            try {
            errorMessage = null;
            return await _actorRepository.testUpdateActionContractInfoValidateForUpdate(targetStore);
        } on ApiException catch (error) {
            errorMessage = "Could not validate TestUpdateAction::ContractInfo";
            throw error;
        }
    }



}



class ContractForActionContractAggregationUpdatePage extends StatefulWidget {
    static const String title = 'View';


    final ContractInfoStore targetStore;

    const ContractForActionContractAggregationUpdatePage({Key key, @required this.targetStore }) : super(key: key);

    @override
    State<StatefulWidget> createState() =>
        _ContractForActionContractAggregationUpdatePageState(targetStore: targetStore);
}

class _ContractForActionContractAggregationUpdatePageState extends State<ContractForActionContractAggregationUpdatePage> {

    final ContractInfoStore targetStore;

    final tableService = locator<TableService>();
    final ContractForActionContractAggregationUpdatePageStore pageStore = ContractForActionContractAggregationUpdatePageStore();
    final ContractForActionContractAggregationUpdateConfig pageConfig = ContractForActionContractAggregationUpdateConfig();
    ContractForActionContractAggregationUpdatePageActions pageActions;

    _ContractForActionContractAggregationUpdatePageState({@required this.targetStore}) {
        pageStore.targetStore = targetStore;



        final navigation = locator<NavigationState>();
        pageActions = ContractForActionContractAggregationUpdatePageActions(navigation, targetStore, pageStore, pageConfig);

        pageStore.initSortAggregatedLists();

        SchedulerBinding.instance.addPostFrameCallback((_) {
            navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ContractForActionContractAggregationUpdatePage.title) + ' - ${targetStore.topic }');
            navigation.setCurrentPageActions(pageActions);
        });
    }
        

    var inputWidgetKeyMap = {
        'topic' : GlobalKey(),
    };

    @override
    Widget build(BuildContext context) {

        LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
            if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
                return getContractForActionContractAggregationUpdateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
            }
            if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
                return getContractForActionContractAggregationUpdateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
            }
            if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
                return getContractForActionContractAggregationUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
            }
            return getContractForActionContractAggregationUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
        });

            return layout;
    }
}
