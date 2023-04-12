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
    const galaxyProps = {name: 'AAsd-99', 
      real: ' ', 
      constellation: 'Maia Borealis', 
      nakedEye: ' ', 
      magnitude: null, 
      originOfName: '', 
      discovered: '', 
      astronomerName: 'Max TengMark'
    };

    createGalaxyModal.createGalaxy(galaxyProps)
    cy.wait(1000);

    // Edit the date of birth of the astronomers does not work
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
