
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #pagesFolderPath(#application.actor)+'blank_page.dart'
// Overwrite: true
// Template name: flutter/lib/ui/pages/blank_page.dart.hbs
// Application: TestTransientRange::Actor

part of actor.ui.pages;

class TestTransientRangeActorBlankPage extends StatelessWidget {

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
                    children: []
                ),
              ),
            )
          ]
    );
  }
}
