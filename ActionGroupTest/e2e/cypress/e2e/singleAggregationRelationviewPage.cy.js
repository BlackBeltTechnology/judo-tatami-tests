import { ApplicationPO } from '../support/ApplicationPO';
import { GalaxiesPagePO} from '../support/GalaxiesPagePO';
import { GalaxyViewPagePO } from '../support/GalaxyViewPagePO';
import { CreateGalaxyModal } from '../support/CreateGalaxyModal';
import { HeaderPO } from '../support/HeaderPO';

describe('GodGalaxies', () => {
  let application;
  let page;
  let pageActions;
  let galaxy;
  let createGalaxyModal;

  before(() => {
    application = new ApplicationPO();
    page = new GalaxiesPagePO();
    pageActions = new HeaderPO();
    galaxy = new GalaxyViewPagePO();
    createGalaxyModal = new CreateGalaxyModal();
  });

  it('Edit astronomers data', () => {
    application.visitGodGalaxies();

    pageActions.openCreateModal();
    createGalaxyModal.createGalaxyForAstronomer();
    cy.wait(1000);
    cy.get('.css-1t674zn:nth(0)').click();
    cy.wait(1000);
    pageActions.edit();
    galaxy.discoverer.editAstronomer();
    pageActions.save();
    galaxy.discoverer.getAstronomerName().should('have.value', 'Max TengMark Edited');
    galaxy.discoverer.getAstronomersBornDate().should('have.value', '03/10/1950');
    cy.go('back');
    pageActions.delete();
  });

});
