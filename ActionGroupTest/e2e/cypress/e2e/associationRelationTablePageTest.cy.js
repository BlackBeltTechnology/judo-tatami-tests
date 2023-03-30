import { ApplicationPO } from '../support/ApplicationPO';
import { GalaxiesPagePO, viewGalaxy } from '../support/GalaxiesPagePO';

describe('GodGalaxies', () => {
  let application;
  let page;

  before(() => {
    application = new ApplicationPO();
    page = new GalaxiesPagePO();
  });

  it('Open matters view', () => {
    application.visitGodGalaxies();

    // Check a galaxy default values coming form backend
    // TODO: check for filters, sorts
    page.getRows().then((items) => {
        page.getCellContentForRow(items[0], 'name').click();
    });
    page.view.navigateToMatterViewPage();
    page.view.getRows().then((items) => {
        page.getCellContentForRow(items[0], 'type').should('have.text', 'dark');
        page.getCellContentForRow(items[0], 'mass').should('have.text', 10);
        page.getCellContentForRow(items[1], 'type').should('have.text', 'dark');
        page.getCellContentForRow(items[1], 'mass').should('have.text', 20);
    });

    application.visitGodGalaxies();
    page.create.open();


    // Set galaxy attributes and clcik on create
    page.create.createGalaxyForCheckAccessViewPage();
    cy.wait(500);
    
    page.view.navigateToMatterViewPage();
    // Check that add and remove works
    page.view.addToListOfMatters();

    page.view.getRows().then((items) => {
        page.getCellContentForRow(items[0], 'type').should('have.text', 'interstellarMedium');
        page.getCellContentForRow(items[0], 'mass').should('have.text', 123);
    });
    page.view.removeFromListOfMetters();
    cy.go('back');
    page.create.deleteGalaxy();

  });

});