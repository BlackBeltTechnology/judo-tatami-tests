
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestUpdateAction::Employee
// Container: default

part of employee.ui.pages.employee.dashboard;


class EmployeeDashboardPageStore extends _EmployeeDashboardPageStore with _$EmployeeDashboardPageStore {}

abstract class _EmployeeDashboardPageStore with Store {



//OPERATIONS
}



class EmployeeDashboardPage extends StatefulWidget {
    static const String title = '';


    @override
    State<StatefulWidget> createState() => _EmployeeDashboardPageState();
}

class _EmployeeDashboardPageState extends State<EmployeeDashboardPage> {
    final tableService = locator<TableService>();
    final EmployeeDashboardPageStore pageStore = EmployeeDashboardPageStore();
    final EmployeeDashboardConfig pageConfig = EmployeeDashboardConfig();
    EmployeeDashboardPageActions pageActions;


        _EmployeeDashboardPageState(){


            final navigation = locator<NavigationState>();
        }
        


    @override
    Widget build(BuildContext context) {

        LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
            if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
                return getEmployeeDashboardMobilePage(context, pageStore
                    , pageConfig);
            }
            if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
                return getEmployeeDashboardTabletPage(context, pageStore
                    , pageConfig);
            }
            if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
                return getEmployeeDashboardDesktopPage(context, pageStore
                    , pageConfig);
            }
            return getEmployeeDashboardDesktopPage(context, pageStore
                , pageConfig);
        });

            return layout;
    }
}
