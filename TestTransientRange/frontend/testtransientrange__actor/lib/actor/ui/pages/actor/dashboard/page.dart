
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTransientRange::Actor
// Container: default

part of actor.ui.pages.actor.dashboard;


class ActorDashboardPageStore extends _ActorDashboardPageStore with _$ActorDashboardPageStore {}

abstract class _ActorDashboardPageStore with Store {



//OPERATIONS
}



class ActorDashboardPage extends StatefulWidget {
    static const String title = '';


    @override
    State<StatefulWidget> createState() => _ActorDashboardPageState();
}

class _ActorDashboardPageState extends State<ActorDashboardPage> {
    final tableService = locator<TableService>();
    final ActorDashboardPageStore pageStore = ActorDashboardPageStore();
    final ActorDashboardConfig pageConfig = ActorDashboardConfig();
    ActorDashboardPageActions pageActions;


        _ActorDashboardPageState(){


            final navigation = locator<NavigationState>();
        }
        


    @override
    Widget build(BuildContext context) {

        LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
            if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
                return getActorDashboardMobilePage(context, pageStore
                    , pageConfig);
            }
            if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
                return getActorDashboardTabletPage(context, pageStore
                    , pageConfig);
            }
            if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
                return getActorDashboardDesktopPage(context, pageStore
                    , pageConfig);
            }
            return getActorDashboardDesktopPage(context, pageStore
                , pageConfig);
        });

            return layout;
    }
}
