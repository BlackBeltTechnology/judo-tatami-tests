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

  it('Loads data', () => {
    application.visitGodGalaxies();
    page.getRows().then((items) => {
        page.getCellContentForRow(items[0], 'name').should('have.text', 'AG-20');
        //page.getCellContentForRow(items[0], 'real').should('have.value', 'undefined');
        page.getCellContentForRow(items[0], 'constellation').should('have.text', 'Maia Borealis');
        page.getCellContentForRow(items[0], 'magnitude').should('have.text', '');
        //page.getCellContentForRow(items[0], 'nakedEye').should('have.text', 'No');
        page.getCellContentForRow(items[0], 'darkMatter').should('have.text', 30);
        page.getCellContentForRow(items[0], 'intergalacticDust').should('have.text', '');
        page.getCellContentForRow(items[0], 'interstellarMedium').should('have.text', '');
        page.getCellContentForRow(items[0], 'discovered').should('have.text', '');
        page.getCellContentForRow(items[1], 'name').should('have.text', 'Acallaris');
        page.getCellContentForRow(items[2], 'name').should('have.text', 'Alcyoneus Nebula');
      });
  });

});
