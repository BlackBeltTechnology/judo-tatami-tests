
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestUpdateAction::Employee
// Container: default

part of employee.ui.pages.contract_for_action.partners.update;


class ContractForActionPartnersUpdatePageStore extends _ContractForActionPartnersUpdatePageStore with _$ContractForActionPartnersUpdatePageStore {}

abstract class _ContractForActionPartnersUpdatePageStore with Store {
    EmployeeRepository _actorRepository = locator<EmployeeRepository>();
    final tableService = locator<TableService>();

    PageState pageState = PageState();

        LoadingState backActionLoadingState;
        LoadingState saveEditActionLoadingState;

    _ContractForActionPartnersUpdatePageStore(){
        
            backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
            saveEditActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    }

    @action
    void initSortAggregatedLists() {
    }

    @observable
    String errorMessage;

    @observable
    PartnerInfoStore targetStore;

    @observable
    ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
        'name' : ErrorMessage(),
    }.asObservable();

    @action
    Future<void> refreshPartnerInfo(PartnerInfoStore targetStore) async {
        try {
            errorMessage = null;
            targetStore.updateWith(await _actorRepository.testUpdateActionPartnerInfoGetByIdentifier(targetStore));
        } on ApiException catch (error) {
            errorMessage = "Could not refresh TestUpdateAction::PartnerInfo";
            throw error;
        }
    }

    @action
    Future<PartnerInfoStore> validate(PartnerInfoStore targetStore) async {
            try {
            errorMessage = null;
            return await _actorRepository.testUpdateActionPartnerInfoValidateForUpdate(targetStore);
        } on ApiException catch (error) {
            errorMessage = "Could not validate TestUpdateAction::PartnerInfo";
            throw error;
        }
    }



}



class ContractForActionPartnersUpdatePage extends StatefulWidget {
    static const String title = 'View';


    final PartnerInfoStore targetStore;

    const ContractForActionPartnersUpdatePage({Key key, @required this.targetStore }) : super(key: key);

    @override
    State<StatefulWidget> createState() =>
        _ContractForActionPartnersUpdatePageState(targetStore: targetStore);
}

class _ContractForActionPartnersUpdatePageState extends State<ContractForActionPartnersUpdatePage> {

    final PartnerInfoStore targetStore;

    final tableService = locator<TableService>();
    final ContractForActionPartnersUpdatePageStore pageStore = ContractForActionPartnersUpdatePageStore();
    final ContractForActionPartnersUpdateConfig pageConfig = ContractForActionPartnersUpdateConfig();
    ContractForActionPartnersUpdatePageActions pageActions;

    _ContractForActionPartnersUpdatePageState({@required this.targetStore}) {
        pageStore.targetStore = targetStore;



        final navigation = locator<NavigationState>();
        pageActions = ContractForActionPartnersUpdatePageActions(navigation, targetStore, pageStore, pageConfig);

        pageStore.initSortAggregatedLists();

        SchedulerBinding.instance.addPostFrameCallback((_) {
            navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ContractForActionPartnersUpdatePage.title) + ' - ${targetStore.name }');
            navigation.setCurrentPageActions(pageActions);
        });
    }
        

    var inputWidgetKeyMap = {
        'name' : GlobalKey(),
    };

    @override
    Widget build(BuildContext context) {

        LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
            if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
                return getContractForActionPartnersUpdateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
            }
            if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
                return getContractForActionPartnersUpdateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
            }
            if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
                return getContractForActionPartnersUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
            }
            return getContractForActionPartnersUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
        });

            return layout;
    }
}
