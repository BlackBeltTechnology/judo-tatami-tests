import { ApplicationPO } from "../support/ApplicationPO";
import { GodGalaxiesTable } from "../support/GodGalaxiesTable";
import { GodGalaxiesView } from "../support/GodGalaxiesView";
import { HeaderPO } from "../support/HeaderPO";
import { ViewGalaxyStarsView } from "../support/ViewGalaxyStarsView";
import { ViewStarPlanetsView } from "../support/ViewStarPlanetsView";
import { ViewPlanetCreateCreatureForm } from "../support/viewstarplanetsviewViewPlanetCreateCreature";
import { ViewCreatureTemplate } from "../support/Interfaces";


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
    createCreatureForm.getId().clear();
    createCreatureForm.create();
    application.getErrorMessage().should('have.text', 'Please make sure all fields are filled in correctly.');
    createCreatureForm.cancel();

    planet.clickOnCreateCreature();

    createCreatureForm.createViewPlanetCreateCreatureForm({} as ViewCreatureTemplate);
    planet.getCreaturesRows().then((items) => {
      planet.getCellContentForCreaturesRow(items[0], 'name').should('have.text', 'Creature');
      planet.getCellContentForCreaturesRow(items[0], 'id').should('have.text', 4);
      planet.getCellContentForCreaturesRow(items[0], 'name').click();
    });

    pageActions.delete();
    application.confirmPageDelete();
  });
});
