import { ApplicationPO } from '../support/ApplicationPO';
import { GalaxiesPagePO, viewGalaxy } from '../support/GalaxiesPagePO';

describe('GodGalaxies', () => {
  let application;
  let page;

  before(() => {
    application = new ApplicationPO();
    page = new GalaxiesPagePO();
  });

  it('Edit astronomers data', () => {
    application.visitGodGalaxies();
    page.create.createGalaxyWithStarsForTest();
    //star per pages
    cy.wait(5000);
    page.create.deleteGalaxy();
  });

});