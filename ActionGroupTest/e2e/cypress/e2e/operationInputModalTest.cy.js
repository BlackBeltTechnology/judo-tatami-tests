import { ApplicationPO } from '../support/ApplicationPO';
import { GalaxiesPagePO, viewGalaxy } from '../support/GalaxiesPagePO';
import { HeaderPO } from '../support/HeaderPO';
import { GalaxyViewPagePO } from '../support/GalaxyViewPagePO';
import { PlanetPagePO } from '../support/PlanetPagePO';

describe('Test create Creature modal', () => {
  let application;
  let page;
  let pageActions;
  let galaxy;
  let planet;

  before(() => {
    application = new ApplicationPO();
    page = new GalaxiesPagePO();
    galaxy = new GalaxyViewPagePO();
    planet = new PlanetPagePO();
    pageActions = new HeaderPO();
  });

  it('Create creature modal test', () => {
    application.visitGodGalaxies();

    page.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    galaxy.stars.getStarsRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    planet.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    planet.clickOnCreateLife();
    planet.creatures.clickOnCreateCreatures();
    planet.creatures.getDefaultId().should('have.value', 5);
    planet.creatures.getDefaultName().should('have.value', 'Creature');
    planet.creatures.cancelCreateCreatureModal();
    //TODO: check for validation error, potentional dervied fields

    planet.creatures.createCreature({});
    planet.creatures.getRowsOfCreatures().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', 'Creature');
      page.getCellContentForRow(items[0], 'id').should('have.text', 5);
      page.getCellContentForRow(items[0], 'name').click();
    });

    pageActions.delete();
  });

});
