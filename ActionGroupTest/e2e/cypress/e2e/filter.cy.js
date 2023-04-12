import { ApplicationPO } from '../support/ApplicationPO';
import { GalaxiesPagePO } from '../support/GalaxiesPagePO';

describe('GodGalaxies', () => {
  let application;
  let page;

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

      page.getRows().then((items) => {
        page.getCellContentForRow(items[0], 'name').should('have.text', 'AG-20');
        page.getCellContentForRow(items[1], 'name').should('have.text', 'Acallaris');
        page.getCellContentForRow(items[2], 'name').should('have.text', 'Alcyoneus Nebula');
      });
  });

});
