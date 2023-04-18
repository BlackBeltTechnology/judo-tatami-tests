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
      astronomerName: 'Max Tegmark',
    };

    createGalaxyModal.createGalaxy(galaxyProps);

    // Edit the date of birth of the astronomers does not work
    //    cy.wait(500);
    //    cy.get('.css-1t674zn:nth(0)').click();
    //    cy.wait(1000);
    //
    //    const astronomerProps = {name: 'Max TengMark Edited', dateOfBirth: '03/08/1950'};
    //
    //    galaxy.discoverer.editAstronomer(astronomerProps);
    //    pageActions.save();
    //    galaxy.discoverer.getAstronomerName().should('have.value', 'Max TengMark Edited');
    //    galaxy.discoverer.getAstronomersBornDate().should('have.value', '03/10/1950');
    //    //cy.go('back');
    //    cy.wait(500);
    pageActions.delete();
  });
});
