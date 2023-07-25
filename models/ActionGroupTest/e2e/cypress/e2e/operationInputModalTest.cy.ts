import { ApplicationPO } from "../../../application/e2e/action_group_test__god/cypress/support/ApplicationPO";
import { GodGalaxiesTable } from "../../../application/e2e/action_group_test__god/cypress/support/GodGalaxiesTable";
import { GodGalaxiesView } from "../../../application/e2e/action_group_test__god/cypress/support/GodGalaxiesView";
import { HeaderPO } from "../../../application/e2e/action_group_test__god/cypress/support/HeaderPO";
import { ViewGalaxyStarsView } from "../../../application/e2e/action_group_test__god/cypress/support/ViewGalaxyStarsView";
import { ViewStarPlanetsView } from "../../../application/e2e/action_group_test__god/cypress/support/ViewStarPlanetsView";
import { ViewPlanetCreateCreatureForm } from "../../../application/e2e/action_group_test__god/cypress/support/viewstarplanetsviewViewPlanetCreateCreature";
import { ViewCreatureTemplate } from "../../../application/e2e/action_group_test__god/cypress/support/Interfaces";


describe('Test create Creature modal', () => {
  let application: ApplicationPO;
  let page: GodGalaxiesTable;
  let pageActions: HeaderPO;
  let galaxy: GodGalaxiesView;
  let star: ViewGalaxyStarsView;
  let planet: ViewStarPlanetsView;
  let createCreatureForm: ViewPlanetCreateCreatureForm;

  before(() => {
    application = new ApplicationPO();
    page = new GodGalaxiesTable();
    galaxy = new GodGalaxiesView();
    star = new ViewGalaxyStarsView();
    pageActions = new HeaderPO();
    planet = new ViewStarPlanetsView();
    createCreatureForm = new ViewPlanetCreateCreatureForm;
  });

  it('Create creature modal test', () => {
    application.visitRoot();
    application.visitGalaxies();

    page.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    galaxy.data.getStarsRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    star.getPlanetsRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    planet.clickOnViewPlanetCreateLifeActionButton();
    cy.wait(1000);
    planet.clickOnCreateCreature();

    cy.wait(1000);
    createCreatureForm.getId().should('have.value', 4);
    createCreatureForm.getName().should('have.value', 'Creature');
    createCreatureForm.cancel();

    planet.clickOnCreateCreature();

    createCreatureForm.createViewPlanetCreateCreatureForm({} as ViewCreatureTemplate);
    planet.getCreaturesRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', 'Creature');
      page.getCellContentForRow(items[0], 'id').should('have.text', 4);
      page.getCellContentForRow(items[0], 'name').click();
    });

    pageActions.delete();
  });
});
