
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #pagesFolderPath(#application.actor)+'error_page.dart'
// Overwrite: true
// Template name: flutter/lib/ui/pages/error_page.dart.hbs
// Application: TestTransientRange::Actor

part of actor.ui.pages;

class TestTransientRangeActorErrorPage extends StatefulWidget {

  final int errorCode;
  final String errorMessage;
  final String errorDescription;
  final Icon icon;
  final String title;
  final String stackTrace;


  TestTransientRangeActorErrorPage({this.errorCode, @required this.errorMessage, this.errorDescription, this.stackTrace, this.icon, this.title});

  @override
  _ErrorPageState createState() => _ErrorPageState();
}

class _ErrorPageState extends State<TestTransientRangeActorErrorPage> {

    _ErrorPageState() {
        final navigation = locator<NavigationState>();
        SchedulerBinding.instance.addPostFrameCallback((_) {
            navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, widget.title ?? 'Error'));
        });
    }

  @override
  Widget build(BuildContext context) {

        return CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if(widget.icon != null)
                        widget.icon,
                      if(widget.errorCode != null)
                        Text(widget.errorCode.toString()),
                      if (widget.errorMessage != null)
                        Text(widget.errorMessage),
                      if (widget.errorDescription != null)
                        Text(widget.errorDescription),
                      if (widget.stackTrace != null)
                        Text(widget.stackTrace),
                    ]
                ),
              ),
            )
          ]
      );
  }
}
