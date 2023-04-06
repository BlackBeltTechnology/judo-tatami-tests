import { ApplicationPO } from '../support/ApplicationPO';
import { GalaxiesPagePO, viewGalaxy } from '../support/GalaxiesPagePO';
import { HeaderPO } from '../support/HeaderPO';
describe('GodGalaxies', () => {
  let application;
  let page;

  before(() => {
    application = new ApplicationPO();
    page = new GalaxiesPagePO();
  });

  it('Naviagte from Creatures view page to planet view page', () => {
    application.visitGodCreatures();
    page.creatureView.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    page.creatureView.clickOnPlanet();
    application.url().should('include', '/view/creature/planet/view');

  });

});
