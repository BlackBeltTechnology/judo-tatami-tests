import { ApplicationPO } from "../../../application/e2e/action_group_test__god/cypress/support/ApplicationPO";
import { GodGalaxiesTable } from "../../../application/e2e/action_group_test__god/cypress/support/GodGalaxiesTable";
import { GodCreaturesTable } from "../../../application/e2e/action_group_test__god/cypress/support/GodCreaturesTable";
import { GodCreaturesView } from "../../../application/e2e/action_group_test__god/cypress/support/GodCreaturesView";


describe('Navigate from a CreatureViewPage to PlanetViewPage', () => {
  let application: ApplicationPO;
  let page: GodGalaxiesTable;
  let creatures: GodCreaturesTable;
  let creature: GodCreaturesView;

  before(() => {
    application = new ApplicationPO();
    page = new GodGalaxiesTable();
    creatures = new GodCreaturesTable();
    creature = new GodCreaturesView();
  });

  it('Naviagte from Creatures view page to planet view page', () => {
    application.visitRoot();
    application.visitCreatures();
    creatures.getRows().then((items) => {
      page.getCellContentForRow(items[2], 'name').click();
    });

    creature.data.getButtonNavigatePlanetActionButton().click();
    application.url().should('include', '/view/creature/planet/view');
  });
});
