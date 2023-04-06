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

  it('Open view galaxy page', () => {
    application.visitGodGalaxies();

    page.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    stars.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    page.planet.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });
    page.planet.clickOnCreateLife();
    page.planet.clickOnCreateCreatures();
    page.planet.getDefaultId().should('have.value', 5);
    page.planet.getDefaultName().should('have.value', 'Creature');
    page.planet.createCreature();
    //TODO: check for validation error, potentional dervied fields?

    page.planet.getRowsOfCreatures().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', 'Creature');
      page.getCellContentForRow(items[0], 'id').should('have.text', 5);
      page.getCellContentForRow(items[0], 'name').click();
    });

    header.delete();
    //page.planet.triggerValidationError();

    /*page.view.checkGalaxyName().should('have.value', 'AG-20');
    page.view.checkRealValue().should('have.text', 'No');
    page.view.checkConsteallationValue().should('have.value', 'Maia Borealis');
    page.view.checkNakedEye().should('have.text', 'No');

    stars.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', 'star');
    });

    application.visitGodGalaxies();

    header.openCreateModal();;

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
    page.view.editPrimitiveCells();

    // Check for validation error
    header.edit();
    page.view.triggerValidationError();
    header.save();
    page.view.getNameValidationError().should('have.text', 'Missing required attribute.');
    page.view.getConstellationValidationError().should('have.text', 'Missing required attribute.');
    page.view.resolveValidationError();
    header.save();
    


    header.delete();*/



  });

});
