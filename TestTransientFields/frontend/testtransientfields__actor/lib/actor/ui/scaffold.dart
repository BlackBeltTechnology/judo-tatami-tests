//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: 'lib/'+#path(#application.actor.name)+'/ui/scaffold.dart'
// Overwrite: true
// Template name: flutter/lib/ui/scaffold.dart.hbs
// Application: TestTransientFields::Actor

import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:flutter_breadcrumb/flutter_breadcrumb.dart';
import 'package:judo_flutter_components/judo_flutter_components.dart';
import 'package:test_transient_fields/actor/injector/injector.dart';
import 'package:test_transient_fields/actor/app.dart';
import 'package:test_transient_fields/actor/app_theme.dart';
import 'package:test_transient_fields/actor/ui/navigation/navigation_state.dart';

/// A responsive scaffold for our application.
/// Displays the navigation drawer alongside the [Scaffold] if the screen/window size is large enough
class TestTransientFieldsActorScaffold extends StatelessWidget {
  const TestTransientFieldsActorScaffold({@required this.body, this.floatingActionButton, Key key}) : super(key: key);

  final Widget body;

  final Widget floatingActionButton;

  @override
  Widget build(BuildContext context) {
    final navigation = locator<NavigationState>();
    final drawer = navigation.isMenuCollapsed(context) ? TestTransientFieldsActorDrawer() : null;
    var customizer = new AppDesignCustomizer();

    return SafeArea(
      child: Scaffold(
        drawer: drawer,
        appBar: PreferredSize(
            preferredSize: Size.fromHeight(105),
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(customizer.getContentMargin(context), 16, 0, 10),
                  child: AppBar(
                    iconTheme: Theme.of(context).iconTheme.copyWith(
                          color: Theme.of(context).primaryColor,
                        ),
                    automaticallyImplyLeading: drawer != null,
                    toolbarHeight: 62,
                    title: getTitle(context, navigation),
                    actions: <Widget>[
                      Padding(
                          padding: EdgeInsets.only(right: customizer.getContentMargin(context)),
                          child: Observer(
                            builder: (_) => Row(
                              children: navigation.currentPageActions != null ? navigation.currentPageActions.getActions(context) : [],
                            ),
                          ))
                    ],
                  ),
                ),
                const Divider()
              ],
            )),
        body: GestureDetector(
          onTap: () => FocusScope.of(context).requestFocus(new FocusNode()),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: new AppDesignCustomizer().getContentMargin(context)),
            child: body,
//                    child: Column(
//                        children: [
//                            Expanded(
//                                child: new Container(
//                                margin: const EdgeInsets.only(left: 116.0, right: 116.0),
//                                child: Divider(
//                                    color: Colors.black,
//                                    height: 1,
//                                )),
//                            ),
//                            body
//                        ],
//                    )
          ),
        ),
        floatingActionButton: floatingActionButton,
      ),
    );
  }

  Widget getTitle(BuildContext context, NavigationState navigation) {
    return Theme(
      child: Observer(
          builder: (_) => Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                if (navigation.currentPageActions != null && navigation.currentPageActions.getBackIcon(context) != null)
                  navigation.currentPageActions.getBackIcon(context),
                Expanded(
                  flex: 1,
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Observer(
                      builder: (_) => BreadCrumb(
                          items: navigation.breadcumbItems,
                          divider: Icon(Icons.chevron_right, size: 20, color: Theme.of(context).dividerColor),
                          overflow: ScrollableOverflow(
                            keepLastDivider: false,
                            direction: Axis.horizontal,
                          )),
                    ),
                    new Container(
                      child: Observer(
                        builder: (_) => Container(
                          padding: new EdgeInsets.only(right: 13.0),
                          child: new Text(
                            navigation.currentTitle,
                            overflow: TextOverflow.ellipsis,
                            style: JudoComponentCustomizer.get().getBreadcumbTitleTextStyle(Theme.of(context)),
                          ),
                        ),
                      ),
                    ),
                  ]),
                ),
              ])),
      data: JudoComponentCustomizer.get().getBreadcumbThemeCustomizer(Theme.of(context)),
    );
  }
}
