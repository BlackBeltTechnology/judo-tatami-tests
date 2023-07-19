import { ApplicationPO } from "../../../application/e2e/action_group_test__god/cypress/support/ApplicationPO";
import { GodGalaxiesTable } from "../../../application/e2e/action_group_test__god/cypress/support/GodGalaxiesTable";
import { GodCreaturesTable } from "../../../application/e2e/action_group_test__god/cypress/support/GodCreaturesTable";


describe('Navigate from a CreatureViewPage to PlanetViewPage', () => {
  let application: ApplicationPO;
  let page: GodGalaxiesTable;
  let creatures: GodCreaturesTable;

  before(() => {
    application = new ApplicationPO();
    page = new GodGalaxiesTable();
    creatures = new GodCreaturesTable();
  });

  it('Naviagte from Creatures view page to planet view page', () => {
    application.visitCreatures();
    creatures.getRows().then((items) => {
      page.getCellContentForRow(items[2], 'name').click();
    });

    //creatures.clickOnPlanet();
    //application.url().should('include', '/view/creature/planet/view');
  });
});
