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

    page.view.checkGalaxyName().should('have.value', 'AG-20');
    page.view.checkRealValue().should('have.text', 'No');
    page.view.checkConsteallationValue().should('have.value', 'Maia Borealis');
    page.view.checkNakedEye().should('have.text', 'No');

    galaxy.stars.getStarsRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', 'star');
    });

    application.visitGodGalaxies();

    pageActions.openCreateModal();;

    // Set galaxy attributes and clcik on create
    createGalaxyModal.createGalaxyForCheckAccessViewPage();
    cy.wait(500);
    application.visitGodGalaxies();
    cy.wait(1000);
    
    page.view.openGalaxy();
    
    // Check values of created galaxy
    page.view.checkGalaxyName().should('have.value', 'AAsD-99');
    page.view.checkRealValue().should('have.text', 'Yes');
    page.view.checkConsteallationValue().should('have.value', 'Maia Borealis');
    page.view.checkMagnitudeValue().should('have.value', 5);
    page.view.checkNakedEye().should('have.text', 'Unknown');

    // TODO: check relation type values, check for derived

    // Check that editing works for primitives
    pageActions.edit();
    page.view.editPrimitiveCells();
    pageActions.save();

    // Check for validation error
    pageActions.edit();
    page.view.triggerValidationError();
    pageActions.save();
    page.view.getNameValidationError().should('have.text', 'Missing required attribute.');
    page.view.getConstellationValidationError().should('have.text', 'Missing required attribute.');
    page.view.resolveValidationError();
    pageActions.save();
    


    pageActions.delete();

  });

});
