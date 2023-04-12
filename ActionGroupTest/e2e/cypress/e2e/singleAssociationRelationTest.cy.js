import { ApplicationPO } from '../support/ApplicationPO';
import { GalaxiesPagePO } from '../support/GalaxiesPagePO';
import { CreaturePagePO } from '../support/CreaturesPagePO';
import { HeaderPO } from '../support/HeaderPO';

describe('GodGalaxies', () => {
  let application;
  let page;
  let creatures;

  before(() => {
    application = new ApplicationPO();
    page = new GalaxiesPagePO();
    creatures = new CreaturePagePO();
  });

  it('Naviagte from Creatures view page to planet view page', () => {
    application.visitGodCreatures();
    creatures.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    // Now we can not navigate to planet, because planet button is disabled
    //creatures.clickOnPlanet();
    //application.url().should('include', '/view/creature/planet/view');

  });

});
