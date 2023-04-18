import { ApplicationPO } from '../support/ApplicationPO';
import { stringComparisons } from '../support/ComparisonTypes';
import { GalaxiesPagePO } from '../support/GalaxiesPagePO';

describe('GodGalaxies', () => {
  let application: ApplicationPO;
  let page: GalaxiesPagePO;

  before(() => {
    application = new ApplicationPO();
    page = new GalaxiesPagePO();
  });

  it('Page reachable via menu', () => {
    application.visitRoot();
    application.getGalaxiesMenuItem().click();

    application.url().should('include', '/god/galaxies/table');
    page.getPageTitle().should('have.text', 'Galaxies');
  });

  it('Table has contents', () => {
    application.visitGodGalaxies();

    page.getPageTitle().should('have.text', 'Galaxies');

    page.getRows().then((items) => {
      expect(items.length).to.equal(10);
    });
  });

  it('Loads data', () => {
    application.visitGodGalaxies();
    page.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', 'AG-20');
      page.getCellContentForRow(items[0], 'constellation').should('have.text', 'Maia Borealis');
      page.getCellContentForRow(items[0], 'magnitude').should('have.text', '');
      page.getCellContentForRow(items[0], 'darkMatter').should('have.text', 30);
      page.getCellContentForRow(items[0], 'intergalacticDust').should('have.text', '');
      page.getCellContentForRow(items[0], 'interstellarMedium').should('have.text', '');
      page.getCellContentForRow(items[0], 'discovered').should('have.text', '12/31/1969, 23:00:00');
      page.getCellContentForRow(items[1], 'name').should('have.text', 'Acallaris');
      page.getCellContentForRow(items[2], 'name').should('have.text', 'Adastreia Galaxy');
    });
  });

  it('Default sort and sort descending by name', () => {
    application.visitGodGalaxies();

    page.getPageTitle().should('have.text', 'Galaxies');

    page.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', 'AG-20');
      page.getCellContentForRow(items[1], 'name').should('have.text', 'Acallaris');
      page.getCellContentForRow(items[2], 'name').should('have.text', 'Adastreia Galaxy');
    });

    page.getSortBy('name').click();

    cy.wait(500);

    page.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', 'Zeta Proioxis');
      page.getCellContentForRow(items[1], 'name').should('have.text', 'Zeta Eusebeia');
      page.getCellContentForRow(items[2], 'name').should('have.text', 'ZC-999');
    });
  });

  it('sort DESC and sort ASC by magnitude', () => {
    application.visitGodGalaxies();

    page.getSortBy('magnitude').click();
    cy.wait(500);
    page.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', 'Malin 1');
      page.getCellContentForRow(items[1], 'name').should('have.text', 'Little Sombrero Galaxy');
      page.getCellContentForRow(items[2], 'name').should('have.text', `Hoag's Object`);
      page.getCellContentForRow(items[0], 'magnitude').should('have.text', '');
      page.getCellContentForRow(items[1], 'magnitude').should('have.text', '');
      page.getCellContentForRow(items[2], 'magnitude').should('have.text', '');
    });

    page.getSortBy('magnitude').click();

    cy.wait(500);

    page.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', 'Milky Way');
      page.getCellContentForRow(items[1], 'name').should('have.text', 'Large Magellanic Cloud');
      page.getCellContentForRow(items[2], 'name').should('have.text', 'Omega Eioneus');
      page.getCellContentForRow(items[0], 'magnitude').should('have.text', -6.5);
      page.getCellContentForRow(items[1], 'magnitude').should('have.text', 0.9);
      page.getCellContentForRow(items[2], 'magnitude').should('have.text', 1.1);
    });
  });

  it('Filter works', () => {
    application.visitGodGalaxies();

    page.filter.open();
    page.filter.filterName('Milky', 'like');
    page.filter.applyFilter();

    cy.wait(500); // mui table lifecycle edge-case yielding faulty columns and correcting it self later

    page.getRows().then((items) => {
      expect(items.length).to.equal(1);

      page.getCellContentForRow(items[0], 'name').should('have.text', 'Milky Way');
      page.getCellContentForRow(items[0], 'magnitude').should('have.text', '-6.5');
    });

    page.filter.open();
    page.filter.clearAllFilter();
    page.filter.filterName('AG-20', 'equal');
    page.filter.applyFilter();

    cy.wait(500); // mui table lifecycle edge-case yielding faulty columns and correcting it self later

    page.getRows().then((items) => {
      expect(items.length).to.equal(1);

      page.getCellContentForRow(items[0], 'name').should('have.text', 'AG-20');
      page.getCellContentForRow(items[0], 'constellation').should('have.text', 'Maia Borealis');
    });

    page.filter.open();
    page.filter.clearAllFilter();
    page.filter.filterName('AG-20', 'notEqual');
    page.filter.applyFilter();

    cy.wait(500); // mui table lifecycle edge-case yielding faulty columns and correcting it self later

    page.getRows().then((items) => {
      expect(items.length).to.equal(10);

      page.getCellContentForRow(items[0], 'name').should('have.text', 'Acallaris');
      page.getCellContentForRow(items[0], 'constellation').should('have.text', 'Eastern Diamond');
    });

    page.filter.open();
    page.filter.clearAllFilter();
    page.filter.filterMagnitude(4.1, 'equal');
    page.filter.applyFilter();

    cy.wait(500); // mui table lifecycle edge-case yielding faulty columns and correcting it self later

    page.getRows().then((items) => {
      expect(items.length).to.equal(1);

      page.getCellContentForRow(items[0], 'name').should('have.text', 'Alcyoneus Nebula');
      page.getCellContentForRow(items[0], 'constellation').should('have.text', 'Large Crown');
    });

    page.filter.open();
    page.filter.clearAllFilter();
    page.filter.filterMagnitude(3.5, 'lessThan');
    page.filter.applyFilter();

    cy.wait(500); // mui table lifecycle edge-case yielding faulty columns and correcting it self later

    page.getRows().then((items) => {
      expect(items.length).to.equal(8);

      page.getCellContentForRow(items[0], 'name').should('have.text', 'Andromeda Galaxy');
      page.getCellContentForRow(items[0], 'constellation').should('have.text', 'Andromeda');
    });

    page.filter.open();
    page.filter.clearAllFilter();
    page.filter.filterMagnitude(3.3, 'greaterThan');
    page.filter.applyFilter();

    cy.wait(500); // mui table lifecycle edge-case yielding faulty columns and correcting it self later

    page.getRows().then((items) => {
      expect(items.length).to.equal(10);

      page.getCellContentForRow(items[0], 'name').should('have.text', 'Alcyoneus Nebula');
      page.getCellContentForRow(items[0], 'constellation').should('have.text', 'Large Crown');
    });

    page.filter.open();
    page.filter.clearAllFilter();
    page.filter.filterMagnitude(6.3, 'lessOrEqual');
    page.filter.applyFilter();

    cy.wait(500); // mui table lifecycle edge-case yielding faulty columns and correcting it self later

    page.getRows().then((items) => {
      expect(items.length).to.equal(10);

      page.getCellContentForRow(items[0], 'name').should('have.text', 'Alcyoneus Nebula');
      page.getCellContentForRow(items[0], 'constellation').should('have.text', 'Large Crown');
    });

    page.filter.open();
    page.filter.clearAllFilter();
    page.filter.filterMagnitude(7.4, 'greaterOrEqual');
    page.filter.applyFilter();

    cy.wait(500); // mui table lifecycle edge-case yielding faulty columns and correcting it self later

    page.getRows().then((items) => {
      expect(items.length).to.equal(2);

      page.getCellContentForRow(items[0], 'name').should('have.text', 'BI-62');
      page.getCellContentForRow(items[0], 'constellation').should('have.text', 'Choloepus Occidentalis');
    });
  });

  it('Has all page actions', () => {
    application.visitGodGalaxies();

    page.getPageTitle().should('have.text', 'Galaxies');

    page.getPageActions().then((items) => {
      expect(items.length).to.equal(2);

      cy.wrap(items[0]).should('have.text', 'Refresh');
      cy.wrap(items[1]).should('have.text', 'Create');
    });
  });
});
