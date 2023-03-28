import { ApplicationPO } from '../support/ApplicationPO';
import { GalaxiesPagePO } from '../support/GalaxiesPagePO';

describe('GodGalaxies', () => {
  let application;
  let page;

  before(() => {
    application = new ApplicationPO();
    page = new GalaxiesPagePO();
  });

  it('Open create galaxy page', () => {
    application.visitGodGalaxies();
    page.create.open();
    page.create.defaultValues().then((items) => {
        expect(items.length).to.equal(7);
        //cy.wrap(items[0]).should('have.text', '');
        //cy.wrap(items[1]).should('have.text', 'Unknown');
    })
  });

});