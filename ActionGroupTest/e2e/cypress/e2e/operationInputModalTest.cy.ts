import { ApplicationPO } from '../support/ApplicationPO';
import { GalaxiesPagePO } from '../support/GalaxiesPagePO';
import { HeaderPO } from '../support/HeaderPO';
import { GalaxyViewPagePO } from '../support/GalaxyViewPagePO';
import { PlanetPagePO } from '../support/PlanetPagePO';

describe('Test create Creature modal', () => {
  let application: ApplicationPO;
  let page: GalaxiesPagePO;
  let pageActions: HeaderPO;
  let galaxy: GalaxyViewPagePO;
  let planet: PlanetPagePO;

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
    planet.creatures.getDefaultId().should('have.value', 4);
    planet.creatures.getDefaultName().should('have.value', 'Creature');
    planet.creatures.cancelCreateCreatureModal();

    planet.creatures.createCreature({});
    planet.creatures.getRowsOfCreatures().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', 'Creature');
      page.getCellContentForRow(items[0], 'id').should('have.text', 4);
      page.getCellContentForRow(items[0], 'name').click();
    });

    pageActions.delete();
    application.confirmDelete();
  });
});
