import { ApplicationPO } from '../support/ApplicationPO';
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

  it('Filter works', () => {
    application.visitGodGalaxies();

    page.filter.open();
    page.filter.nameLike('Milky');
    page.filter.applyFilter();

    cy.wait(500); // mui table lifecycle edge-case yielding faulty columns and correcting it self later

    page.getRows().then((items) => {
      expect(items.length).to.equal(1);

      page.getCellContentForRow(items[0], 'name').should('have.text', 'Milky Way');
      page.getCellContentForRow(items[0], 'magnitude').should('have.text', '-6.5');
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
