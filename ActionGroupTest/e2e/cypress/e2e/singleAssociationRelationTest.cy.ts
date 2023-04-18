import { ApplicationPO } from '../support/ApplicationPO';
import { GalaxiesPagePO } from '../support/GalaxiesPagePO';
import { CreaturePagePO } from '../support/CreaturesPagePO';

describe('Navigate from a CreatureViewPage to PlanetViewPage', () => {
  let application: ApplicationPO;
  let page: GalaxiesPagePO;
  let creatures: CreaturePagePO;

  before(() => {
    application = new ApplicationPO();
    page = new GalaxiesPagePO();
    creatures = new CreaturePagePO();
  });

  it('Naviagte from Creatures view page to planet view page', () => {
    application.visitGodCreatures();
    creatures.getRows().then((items) => {
      page.getCellContentForRow(items[2], 'name').click();
    });

    creatures.clickOnPlanet();
    application.url().should('include', '/view/creature/planet/view');
  });
});
