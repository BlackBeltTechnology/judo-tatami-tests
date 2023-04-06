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

  it('Open matters view and loads data', () => {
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
  });

  it('Open matters view and sort', () => {
    application.visitGodGalaxies();

    page.getRows().then((items) => {
        page.getCellContentForRow(items[0], 'name').click();
    });
    page.view.navigateToMatterViewPage();
    page.sortGalaxyMattersBy('mass').click();
    cy.wait(500);
    page.view.getRows().then((items) => {
        page.getCellContentForRow(items[0], 'type').should('have.text', 'dark');
        page.getCellContentForRow(items[0], 'mass').should('have.text', 20);
        page.getCellContentForRow(items[1], 'type').should('have.text', 'dark');
        page.getCellContentForRow(items[1], 'mass').should('have.text', 10);
    });
    page.sortGalaxyMattersBy('mass').click();
  });

  it('Open matters view and filter', () => {
    application.visitGodGalaxies();

    page.getRows().then((items) => {
        page.getCellContentForRow(items[0], 'name').click();
    });

    // numeric types (eq, lt, gt, gte, lte)
    page.view.navigateToMatterViewPage();
    page.view.openMatterFilter();
    page.view.filterMassEqual(20);
    page.view.applyMatterFilter();
    cy.wait(500);
    page.view.getRows().then((items) => {
        page.getCellContentForRow(items[0], 'type').should('have.text', 'dark');
        page.getCellContentForRow(items[0], 'mass').should('have.text', 20);
    });
    page.view.clearAllMatterFilter();

    page.view.filterMassLessThan(20);
    page.view.applyMatterFilter();
    cy.wait(500);
    page.view.getRows().then((items) => {
        page.getCellContentForRow(items[0], 'type').should('have.text', 'dark');
        page.getCellContentForRow(items[0], 'mass').should('have.text', 10);
    });
    page.view.clearAllMatterFilter();

    page.view.filterMassGreaterThan(5);
    page.view.applyMatterFilter();
    cy.wait(500);
    page.view.getRows().then((items) => {
        page.getCellContentForRow(items[0], 'type').should('have.text', 'dark');
        page.getCellContentForRow(items[0], 'mass').should('have.text', 10);
    });
    page.view.clearAllMatterFilter();

    page.view.filterMassLessThanOrEqual(20);
    page.view.applyMatterFilter();
    cy.wait(500);
    page.view.getRows().then((items) => {
        page.getCellContentForRow(items[0], 'type').should('have.text', 'dark');
        page.getCellContentForRow(items[0], 'mass').should('have.text', 10);
    });
    page.view.clearAllMatterFilter();

    page.view.filterMassGreaterThanOrEqual(20);
    page.view.applyMatterFilter();
    cy.wait(500);
    page.view.getRows().then((items) => {
        page.getCellContentForRow(items[0], 'type').should('have.text', 'dark');
        page.getCellContentForRow(items[0], 'mass').should('have.text', 20);
    });
    page.view.clearAllMatterFilter();
  });

  /*it('Test Add and Remove works', () => {
    application.visitGodGalaxies();
    header.openCreateModal();;


    // Set galaxy attributes and clcik on create
    createGalaxyModal.createGalaxyForCheckAccessViewPage();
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
    header.delete();
  });*/

});
