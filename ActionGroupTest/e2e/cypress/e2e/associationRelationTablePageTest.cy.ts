import { ApplicationPO } from '../support/ApplicationPO';
import { GalaxiesPagePO } from '../support/GalaxiesPagePO';
import { HeaderPO } from '../support/HeaderPO';
import { GalaxyViewPagePO } from '../support/GalaxyViewPagePO';
import { CreateGalaxyModal } from '../support/CreateGalaxyModal';
import { Galaxy } from '../support/Interfaces';

describe('Test galaxy matters values and actions', () => {
  let application: ApplicationPO;
  let page: GalaxiesPagePO;
  let pageAction: HeaderPO;
  let galaxy: GalaxyViewPagePO;
  let createGalaxyModal: CreateGalaxyModal;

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
    cy.wait(500);
    galaxy.matters.getRows().then((items) => {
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
    cy.wait(500);
    galaxy.matters.navigateToMatterViewPage();
    galaxy.matters.sortGalaxyMattersBy('mass').click();
    cy.wait(500);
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

    cy.wait(500);
    page.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    // numeric types (eq, lt, gt, gte, lte)
    cy.wait(500);
    galaxy.matters.navigateToMatterViewPage();
    cy.wait(500);
    galaxy.matters.openMatterFilter();
    galaxy.matters.filterMass(20, 'equal');
    galaxy.matters.applyMatterFilter();
    cy.wait(500);
    galaxy.matters.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'type').should('have.text', 'dark');
      page.getCellContentForRow(items[0], 'mass').should('have.text', 20);
    });
    galaxy.matters.clearAllMatterFilter();
    cy.wait(500);

    galaxy.matters.filterMass(20, 'lessThan');
    galaxy.matters.applyMatterFilter();
    cy.wait(500);
    galaxy.matters.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'type').should('have.text', 'dark');
      page.getCellContentForRow(items[0], 'mass').should('have.text', 10);
    });
    galaxy.matters.clearAllMatterFilter();

    cy.wait(500);
    galaxy.matters.filterMass(5, 'greaterThan');
    galaxy.matters.applyMatterFilter();
    cy.wait(500);
    galaxy.matters.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'type').should('have.text', 'dark');
      page.getCellContentForRow(items[0], 'mass').should('have.text', 10);
    });
    galaxy.matters.clearAllMatterFilter();

    cy.wait(500);
    galaxy.matters.filterMass(20, 'lessOrEqual');
    galaxy.matters.applyMatterFilter();
    cy.wait(500);
    galaxy.matters.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'type').should('have.text', 'dark');
      page.getCellContentForRow(items[0], 'mass').should('have.text', 10);
    });
    galaxy.matters.clearAllMatterFilter();

    cy.wait(500);
    galaxy.matters.filterMass(20, 'greaterOrEqual');
    galaxy.matters.applyMatterFilter();
    cy.wait(500);
    galaxy.matters.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'type').should('have.text', 'dark');
      page.getCellContentForRow(items[0], 'mass').should('have.text', 20);
    });
    galaxy.matters.clearAllMatterFilter();
  });

  it('Test Add and Remove works', () => {
    cy.wait(500);
    application.visitGodGalaxies();
    cy.wait(500);
    pageAction.openCreateModal();

    const galaxyProps: Galaxy = {
      name: 'AAsd-99',
      real: 'true',
      constellation: 'Maia Borealis',
      discovered: '03/29/2023 03:11',
    };

    // Set galaxy attributes and clcik on create
    createGalaxyModal.createGalaxy(galaxyProps);
    cy.wait(1000);
    galaxy.data.getGalaxyName().should('have.value', galaxyProps.name);
    galaxy.data.getRealValue().should('have.text', 'Yes');

    galaxy.matters.navigateToMatterViewPage();
    cy.wait(500);
    // Check that add and remove works
    galaxy.matters.addToListOfMatters(3);

    galaxy.matters.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'type').should('have.text', 'intergalacticDust');
      page.getCellContentForRow(items[0], 'mass').should('have.text', 85);
    });
    galaxy.matters.removeFromListOfMatters(0);
    cy.go('back');
    pageAction.delete();
    application.confirmDelete();
  });
});
