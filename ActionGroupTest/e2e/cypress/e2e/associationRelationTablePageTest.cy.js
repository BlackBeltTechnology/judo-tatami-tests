import { ApplicationPO } from '../support/ApplicationPO';
import { GalaxiesPagePO, viewGalaxy } from '../support/GalaxiesPagePO';
import { HeaderPO } from '../support/HeaderPO';
import { GalaxyViewPagePO } from '../support/GalaxyViewPagePO';
import { CreateGalaxyModal } from '../support/CreateGalaxyModal';

describe('Test galaxy matters values and actions', () => {
  let application;
  let page;
  let pageAction;
  let galaxy;
  let createGalaxyModal;

  before(() => {
    application = new ApplicationPO();
    page = new GalaxiesPagePO();
    pageAction = new HeaderPO();
    galaxy = new GalaxyViewPagePO();
    createGalaxyModal = new CreateGalaxyModal();
  });

  it('Open matters view and loads data', () => {
    application.visitGodGalaxies();

    // Check a galaxy default values coming form backend
    page.getRows().then((items) => {
        page.getCellContentForRow(items[0], 'name').click();
    });
    cy.wait(500);
    galaxy.matters.navigateToMatterViewPage();
    cy.wait(1000);
    galaxy.matters.getRows().then((items) => {
        page.getCellContentForRow(items[0], 'type').should('have.text', 'dark');
        page.getCellContentForRow(items[0], 'mass').should('have.text', 10);
        page.getCellContentForRow(items[1], 'type').should('have.text', 'dark');
        page.getCellContentForRow(items[1], 'mass').should('have.text', 20);
    });
    cy.wait(2000);
  });

  it('Open matters view and sort', () => {
    application.visitGodGalaxies();

    page.getRows().then((items) => {
        page.getCellContentForRow(items[0], 'name').click();
    });
    cy.wait(500);
    galaxy.matters.navigateToMatterViewPage();
    galaxy.matters.sortGalaxyMattersBy('mass').click();
    cy.wait(1000);
    galaxy.matters.getRows().then((items) => {
        page.getCellContentForRow(items[0], 'type').should('have.text', 'dark');
        page.getCellContentForRow(items[0], 'mass').should('have.text', 20);
        page.getCellContentForRow(items[1], 'type').should('have.text', 'dark');
        page.getCellContentForRow(items[1], 'mass').should('have.text', 10);
    });
    galaxy.matters.sortGalaxyMattersBy('mass').click();
  });

  it('Open matters view and filter', () => {
    application.visitGodGalaxies();

    cy.wait(1000);
    page.getRows().then((items) => {
        page.getCellContentForRow(items[0], 'name').click();
    });

    // numeric types (eq, lt, gt, gte, lte)
    cy.wait(1000);
    galaxy.matters.navigateToMatterViewPage();
    cy.wait(1000);
    galaxy.matters.openMatterFilter();
    galaxy.matters.filterMassEqual(20);
    galaxy.matters.applyMatterFilter();
    cy.wait(500);
    galaxy.matters.getRows().then((items) => {
        page.getCellContentForRow(items[0], 'type').should('have.text', 'dark');
        page.getCellContentForRow(items[0], 'mass').should('have.text', 20);
    });
    galaxy.matters.clearAllMatterFilter();
    cy.wait(500);

    galaxy.matters.filterMassLessThan(20);
    galaxy.matters.applyMatterFilter();
    cy.wait(500);
    galaxy.matters.getRows().then((items) => {
        page.getCellContentForRow(items[0], 'type').should('have.text', 'dark');
        page.getCellContentForRow(items[0], 'mass').should('have.text', 10);
    });
    galaxy.matters.clearAllMatterFilter();

    cy.wait(500);
    galaxy.matters.filterMassGreaterThan(5);
    galaxy.matters.applyMatterFilter();
    cy.wait(500);
    galaxy.matters.getRows().then((items) => {
        page.getCellContentForRow(items[0], 'type').should('have.text', 'dark');
        page.getCellContentForRow(items[0], 'mass').should('have.text', 10);
    });
    galaxy.matters.clearAllMatterFilter();

    cy.wait(500);
    galaxy.matters.filterMassLessThanOrEqual(20);
    galaxy.matters.applyMatterFilter();
    cy.wait(500);
    galaxy.matters.getRows().then((items) => {
        page.getCellContentForRow(items[0], 'type').should('have.text', 'dark');
        page.getCellContentForRow(items[0], 'mass').should('have.text', 10);
    });
    galaxy.matters.clearAllMatterFilter();

    cy.wait(500);
    galaxy.matters.filterMassGreaterThanOrEqual(20);
    galaxy.matters.applyMatterFilter();
    cy.wait(500);
    galaxy.matters.getRows().then((items) => {
        page.getCellContentForRow(items[0], 'type').should('have.text', 'dark');
        page.getCellContentForRow(items[0], 'mass').should('have.text', 20);
    });
    galaxy.matters.clearAllMatterFilter();
  });

  it('Test Add and Remove works', () => {
    cy.wait(1000);
    application.visitGodGalaxies();
    cy.wait(1000);
    pageAction.openCreateModal();

    const galaxyProps = {
      name: 'AAsd-99', 
      real: 'true', 
      constellation: 'Maia Borealis', 
      nakedEye: ' ', 
      magnitude: null, 
      originOfName: '', 
      discovered: '03/29/2023 03:11', 
      astronomerName: ''
    };
    // Set galaxy attributes and clcik on create
    createGalaxyModal.createGalaxy(galaxyProps);
    cy.wait(1000);
    
    galaxy.matters.navigateToMatterViewPage();
    cy.wait(1000);
    // Check that add and remove works
    galaxy.matters.addToListOfMatters(4);

    galaxy.matters.getRows().then((items) => {
        page.getCellContentForRow(items[0], 'type').should('have.text', 'interstellarMedium');
        page.getCellContentForRow(items[0], 'mass').should('have.text', 123);
    });
    galaxy.matters.removeFromListOfMatters(0);
    cy.go('back');
    pageAction.delete();
  });

});
