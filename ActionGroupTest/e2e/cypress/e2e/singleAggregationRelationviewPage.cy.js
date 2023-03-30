import { ApplicationPO } from '../support/ApplicationPO';
import { GalaxiesPagePO, viewGalaxy } from '../support/GalaxiesPagePO';

describe('GodGalaxies', () => {
  let application;
  let page;

  before(() => {
    application = new ApplicationPO();
    page = new GalaxiesPagePO();
  });

  it('Edit astronomers data', () => {
    application.visitGodGalaxies();


    page.create.createGalaxyForAstronomer();
    page.astronomerEditor.editAstronomer();
    page.astronomerEditor.getAstronomerName().should('have.value', 'Max TengMark Edited');
    page.astronomerEditor.getAstronomersBornDate().should('have.value', '03/10/1950');
    cy.go('back');
    page.create.deleteGalaxy();
  });

});