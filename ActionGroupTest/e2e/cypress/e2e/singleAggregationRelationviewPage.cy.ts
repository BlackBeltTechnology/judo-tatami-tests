import { ApplicationPO } from '../support/ApplicationPO';
import { GalaxiesPagePO } from '../support/GalaxiesPagePO';
import { GalaxyViewPagePO } from '../support/GalaxyViewPagePO';
import { CreateGalaxyModal } from '../support/CreateGalaxyModal';
import { HeaderPO } from '../support/HeaderPO';
import { Galaxy } from '../support/Interfaces';

describe('Edit astronomer', () => {
  let application: ApplicationPO;
  let page: GalaxiesPagePO;
  let pageActions: HeaderPO;
  let galaxy: GalaxyViewPagePO;
  let createGalaxyModal: CreateGalaxyModal;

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
    const galaxyProps: Galaxy = {
      name: 'AAsd-99',
      constellation: 'Maia Borealis',
      astronomerName: 'Max TegMark',
    };

    createGalaxyModal.createGalaxy(galaxyProps);

    cy.wait(500);
    galaxy.data.getGalaxyName().should('have.value', galaxyProps.name);
    galaxy.data.getAstronomer().should('have.value', 'Max TegMark - 1950-01-10');
    galaxy.discoverer.clickOnEditAstronomer();
    cy.wait(1000);  
    
    const astronomerProps = {name: 'Max TegMark Edited', dateOfBirth: '01/08/1950'};
    galaxy.discoverer.editAstronomer(astronomerProps);
    pageActions.save();
    galaxy.discoverer.getAstronomerName().should('have.value', 'Max TegMark Edited');
    galaxy.discoverer.getAstronomersBornDate().should('have.value', '01/08/1950');
    pageActions.pageBack();
    galaxy.data.getAstronomer().should('have.value', 'Max TegMark Edited - 1950-01-08');

    const restoreAstronomerProps = {name: 'Max TegMark', dateOfBirth: '01/10/1950'};
    galaxy.discoverer.clickOnEditAstronomer();
    cy.wait(1000);
    galaxy.discoverer.editAstronomer(restoreAstronomerProps);
    pageActions.save();
    pageActions.pageBack();
    galaxy.data.getAstronomer().should('have.value', 'Max TegMark - 1950-01-10');
    pageActions.delete();
    application.confirmDelete();
  });
});
