import { ApplicationPO } from '../support/ApplicationPO';
import { GalaxiesPagePO, viewGalaxy } from '../support/GalaxiesPagePO';
import { HeaderPO } from '../support/HeaderPO';
describe('GodGalaxies', () => {
  let application;
  let page;
  let header;

  before(() => {
    application = new ApplicationPO();
    page = new GalaxiesPagePO();
    header = new HeaderPO();
  });

  it('Edit astronomers data', () => {
    application.visitGodGalaxies();

    header.openCreateModal();
    createGalaxyModal.createGalaxyForAstronomer();
    cy.wait(1000);
    cy.get('.css-1t674zn:nth(0)').click();
    cy.wait(1000);
    header.edit();
    page.astronomerEditor.editAstronomer();
    header.save();
    page.astronomerEditor.getAstronomerName().should('have.value', 'Max TengMark Edited');
    page.astronomerEditor.getAstronomersBornDate().should('have.value', '03/10/1950');
    cy.go('back');
    header.delete();
  });

});
