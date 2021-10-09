part of employee.ui.pages.employee.contract_for_action.view;

class EmployeeContractForActionViewConfig {
                TableConfig partnersTableConfig = TableConfig(
                      sortColumnIndex: 0,
                      sortColumnName: 'name',
                );
                TableConfig contractAggregationTableConfig = TableConfig(
                      sortColumnIndex: 0,
                      sortColumnName: 'topic',
                );
    EmployeeContractForActionViewPageBackAction backAction;
    EmployeeContractForActionViewPageExtendActions extendActions;
}
