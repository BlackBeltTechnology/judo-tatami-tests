import { ApplicationPO } from '../../../application/e2e/action_group_test__god/cypress/support/ApplicationPO';
import { GodGalaxiesTable } from '../../../application/e2e/action_group_test__god/cypress/support/GodGalaxiesTable';

describe('GodGalaxies', () => {
  let application: ApplicationPO;
  let page: GodGalaxiesTable;

  before(() => {
    application = new ApplicationPO();
    page = new GodGalaxiesTable();
  });

  it('Page reachable via menu', () => {
    application.visitRoot();
    application.visitGalaxies();

    application.url().should('include', '/god/galaxies/table');
    page.getPageTitle().should('have.text', 'Galaxies');
  });

  it('Table has contents', () => {
    application.visitRoot();
    application.visitGalaxies();

    page.getRows().then((items) => {
      expect(items.length).to.equal(25);
    });
  });

  it('Loads data', () => {
    application.visitRoot();
    application.visitGalaxies();
    page.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', 'Acallaris');
      page.getCellContentForRow(items[0], 'constellation').should('have.text', 'Eastern Diamond');
      page.getCellContentForRow(items[0], 'magnitude').should('have.text', '');
      page.getCellContentForRow(items[0], 'darkMatter').should('have.text', '5,678');
      page.getCellContentForRow(items[0], 'intergalacticDust').should('have.text', 85);
      page.getCellContentForRow(items[0], 'interstellarMedium').should('have.text', 123);
      page.getCellContentForRow(items[0], 'discovered').should('have.text', '');
      page.getCellContentForRow(items[1], 'name').should('have.text', 'Adastreia Galaxy');
      page.getCellContentForRow(items[2], 'name').should('have.text', 'AG-20');
    });
  });

  it('Default sort and sort descending by name', () => {
    application.visitRoot();
    application.visitGalaxies();

    page.getPageTitle().should('have.text', 'Galaxies');

    page.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', 'Acallaris');
      page.getCellContentForRow(items[1], 'name').should('have.text', 'Adastreia Galaxy');
      page.getCellContentForRow(items[2], 'name').should('have.text', 'AG-20');
    });

    page.sortBy('name').click();

    cy.wait(500);

    page.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', 'Zeta Proioxis');
      page.getCellContentForRow(items[1], 'name').should('have.text', 'Zeta Eusebeia');
      page.getCellContentForRow(items[2], 'name').should('have.text', 'ZC-999');
    });
  });

  it('sort DESC and sort ASC by magnitude', () => {
    application.visitRoot();
    application.visitGalaxies();

    page.sortBy('magnitude').click();
    cy.wait(500);

    page.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', 'Milky Way');
      page.getCellContentForRow(items[1], 'name').should('have.text', 'Large Magellanic Cloud');
      page.getCellContentForRow(items[2], 'name').should('have.text', 'Omega Eioneus');
      page.getCellContentForRow(items[0], 'magnitude').should('have.text', -6.5);
      page.getCellContentForRow(items[1], 'magnitude').should('have.text', 0.9);
      page.getCellContentForRow(items[2], 'magnitude').should('have.text', 1.1);

    page.sortBy('magnitude').click();

    cy.wait(500);

    page.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', 'Sombrero Galaxy');
      page.getCellContentForRow(items[1], 'name').should('have.text', 'Zeta Proioxis');
      page.getCellContentForRow(items[2], 'name').should('have.text', `Icarius Galaxy`);
      page.getCellContentForRow(items[0], 'magnitude').should('have.text', '');
      page.getCellContentForRow(items[1], 'magnitude').should('have.text', '');
      page.getCellContentForRow(items[2], 'magnitude').should('have.text', '');
    });
    });
  });

  it('Filter works', () => {
    application.visitRoot();
    application.visitGalaxies();

    page.filter.openFilterDialog();
    page.filter.filterName('Milky', 'like', 0);
    page.filter.applyFilter();

    cy.wait(500); // mui table lifecycle edge-case yielding faulty columns and correcting it self later

    page.getRows().then((items) => {
      expect(items.length).to.equal(1);

      page.getCellContentForRow(items[0], 'name').should('have.text', 'Milky Way');
      page.getCellContentForRow(items[0], 'magnitude').should('have.text', '-6.5');
    });

    page.filter.openFilterDialog();
    page.filter.clearAllFilter();
    page.filter.filterName('AG-20', 'equal', 0);
    page.filter.applyFilter();

    cy.wait(500); // mui table lifecycle edge-case yielding faulty columns and correcting it self later

    page.getRows().then((items) => {
      expect(items.length).to.equal(1);

      page.getCellContentForRow(items[0], 'name').should('have.text', 'AG-20');
      page.getCellContentForRow(items[0], 'constellation').should('have.text', 'Maia Borealis');
    });

    page.filter.openFilterDialog();
    page.filter.clearAllFilter();
    page.filter.filterName('AG-20', 'notEqual', 0);
    page.filter.applyFilter();

    cy.wait(500); // mui table lifecycle edge-case yielding faulty columns and correcting it self later

    page.getRows().then((items) => {
      expect(items.length).to.equal(10);

      page.getCellContentForRow(items[0], 'name').should('have.text', 'Acallaris');
      page.getCellContentForRow(items[0], 'constellation').should('have.text', 'Eastern Diamond');
    });

    page.filter.openFilterDialog();
    page.filter.clearAllFilter();
    page.filter.filterMagnitude(4.1, 'equal', 0);
    page.filter.applyFilter();

    cy.wait(500); // mui table lifecycle edge-case yielding faulty columns and correcting it self later

    page.getRows().then((items) => {
      expect(items.length).to.equal(1);

      page.getCellContentForRow(items[0], 'name').should('have.text', 'Alcyoneus Nebula');
      page.getCellContentForRow(items[0], 'constellation').should('have.text', 'Large Crown');
    });

    page.filter.openFilterDialog();
    page.filter.clearAllFilter();
    page.filter.filterMagnitude(3.5, 'lessThan', 0);
    page.filter.applyFilter();

    cy.wait(500); // mui table lifecycle edge-case yielding faulty columns and correcting it self later

    page.getRows().then((items) => {
      expect(items.length).to.equal(8);

      page.getCellContentForRow(items[0], 'name').should('have.text', 'Andromeda Galaxy');
      page.getCellContentForRow(items[0], 'constellation').should('have.text', 'Andromeda');
    });

    page.filter.openFilterDialog();
    page.filter.clearAllFilter();
    page.filter.filterMagnitude(3.3, 'greaterThan', 0);
    page.filter.applyFilter();

    cy.wait(500); // mui table lifecycle edge-case yielding faulty columns and correcting it self later

    page.getRows().then((items) => {
      expect(items.length).to.equal(10);

      page.getCellContentForRow(items[0], 'name').should('have.text', 'Alcyoneus Nebula');
      page.getCellContentForRow(items[0], 'constellation').should('have.text', 'Large Crown');
    });

    page.filter.openFilterDialog();
    page.filter.clearAllFilter();
    page.filter.filterMagnitude(6.3, 'lessOrEqual', 0);
    page.filter.applyFilter();

    cy.wait(500); // mui table lifecycle edge-case yielding faulty columns and correcting it self later

    page.getRows().then((items) => {
      expect(items.length).to.equal(10);

      page.getCellContentForRow(items[0], 'name').should('have.text', 'Alcyoneus Nebula');
      page.getCellContentForRow(items[0], 'constellation').should('have.text', 'Large Crown');
    });

    page.filter.openFilterDialog();
    page.filter.clearAllFilter();
    page.filter.filterMagnitude(7.4, 'greaterOrEqual', 0);
    page.filter.applyFilter();

    cy.wait(500); // mui table lifecycle edge-case yielding faulty columns and correcting it self later

    page.getRows().then((items) => {
      expect(items.length).to.equal(3);

      page.getCellContentForRow(items[0], 'name').should('have.text', 'BI-62');
      page.getCellContentForRow(items[0], 'constellation').should('have.text', 'Choloepus Occidentalis');
    });
  });

  it('Has all page actions', () => {
    application.visitRoot();
    application.visitGalaxies();

    page.getPageTitle().should('have.text', 'Galaxies');

    page.getPageActions().then((items) => {
      expect(items.length).to.equal(2);

      cy.wrap(items[0]).should('have.text', 'Refresh');
      cy.wrap(items[1]).should('have.text', 'Create');
    });
  });
});
