import { ApplicationPO } from '../support/ApplicationPO';
import { GalaxiesPagePO, viewGalaxy } from '../support/GalaxiesPagePO';
import { GalaxyViewPagePO } from '../support/GalaxyViewPagePO';
import { HeaderPO } from '../support/HeaderPO';
import { CreateGalaxyModal } from '../support/CreateGalaxyModal';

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

  it('Open view galaxy page and values are fine', () => {
    application.visitGodGalaxies();

    page.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    galaxy.data.checkGalaxyName().should('have.value', 'AG-20');
    galaxy.data.checkRealValue().should('have.text', 'No');
    galaxy.data.checkConsteallationValue().should('have.value', 'Maia Borealis');
    galaxy.data.checkNakedEye().should('have.text', 'No');

    galaxy.stars.getStarsRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', 'star');
    });

    application.visitGodGalaxies();

    pageActions.openCreateModal();

    const galaxyProps = {
      name: 'AAsD-99', 
      real: 'true', 
      constellation: 'Maia Borealis', 
      nakedEye: ' ', 
      magnitude: 5, 
      originOfName: '', 
      discovered: '03/29/2023 03:11', 
      astronomerName: 'Neil deGrasse Tyson'
    };

    // Set galaxy attributes and clcik on create
    createGalaxyModal.createGalaxy(galaxyProps);
    cy.wait(500);
    application.visitGodGalaxies();
    cy.wait(1000);
    
    page.openGalaxy('AAsD-99');
    
    // Check values of created galaxy
    galaxy.data.checkGalaxyName().should('have.value', 'AAsD-99');
    galaxy.data.checkRealValue().should('have.text', 'Yes');
    galaxy.data.checkConsteallationValue().should('have.value', 'Maia Borealis');
    galaxy.data.checkMagnitudeValue().should('have.value', 5);
    galaxy.data.checkNakedEye().should('have.text', 'Unknown');
    // TODO: check for derived

    // Check that editing works for primitives
    const editProps = {
      name: 'Changed Name', 
      real: 'true', 
      constellation: 'Maia Borealis', 
      nakedEye: ' ', 
      magnitude: 10, 
      originOfName: '', 
      discovered: '03/19/2023 03:11', 
      astronomerName: ''
    };
    galaxy.data.editPrimitiveCells(editProps);
    pageActions.save();

    galaxy.data.checkGalaxyName().should('have.value', 'Changed Name');
    galaxy.data.checkRealValue().should('have.text', 'Yes');
    galaxy.data.checkConsteallationValue().should('have.value', 'Maia Borealis');
    galaxy.data.checkMagnitudeValue().should('have.value', 10);

    // Check for validation error
    cy.wait(1000);
    galaxy.data.triggerValidationError();
    pageActions.save();
    cy.wait(500);
    galaxy.data.getNameValidationError().should('have.text', 'Missing required attribute.');
    galaxy.data.getConstellationValidationError().should('have.text', 'Missing required attribute.');
    galaxy.data.resolveValidationError();
    pageActions.save();
    
    pageActions.delete();

  });

});
