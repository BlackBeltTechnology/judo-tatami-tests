import { ApplicationPO } from '../support/ApplicationPO';
import { CreateGalaxyModal } from '../support/CreateGalaxyModal';
import { GalaxiesPagePO } from '../support/GalaxiesPagePO';
import { GalaxyViewPagePO } from '../support/GalaxyViewPagePO';
import { HeaderPO } from '../support/HeaderPO';

describe('GodGalaxies', () => {
  let application;
  let page;
  let pageActions;
  let createGalaxyModal;
  let galaxy;

  before(() => {
    application = new ApplicationPO();
    page = new GalaxiesPagePO();
    pageActions = new HeaderPO();
    createGalaxyModal = new CreateGalaxyModal();
    galaxy = new GalaxyViewPagePO();
  });

  it('Create a Galaxy', () => {
    application.visitGodGalaxies();

    // Open create galaxy form
    pageActions.openCreateModal();;

    // Check default values
    createGalaxyModal.nameDefaultValue().should('have.value', '');
    createGalaxyModal.realDefaultValue().should('have.text', 'Unknown');
    createGalaxyModal.magnitudeDefaultValue().should('have.value', '');
    let date = new Date().toLocaleString('en-US', {year: 'numeric', month: '2-digit', day: '2-digit', hour: '2-digit', minute: '2-digit', hour12: false});
    let splittedDate = date.split(',');
    date = splittedDate[0] + splittedDate[1];
    createGalaxyModal.discoveredDefaultValue().should('have.value', date);
    createGalaxyModal.astronomerDefaultValue().should('have.value', '');

    // Click on create and expect validation errors
    createGalaxyModal.clickCreateWithUnfilledMandatoryAtributes();
    createGalaxyModal.getNameFieldError().should('have.text', 'Missing required attribute.');
    createGalaxyModal.getConstellationFieldError().should('have.text', 'Missing required attribute.');
    createGalaxyModal.closeErrorsSnackBar();

    // Set galaxy attributes and clcik on create
    createGalaxyModal.createGalaxy();

    // Check values of created galaxy
    page.getPageTitle().should('have.text', 'AsD-99');
    galaxy.data.checkGalaxyName().should('have.value', 'AsD-99');
    galaxy.data.checkRealValue().should('have.text', 'Yes');
    galaxy.data.checkConsteallationValue().should('have.value', 'Maia Borealis');
    galaxy.data.checkMagnitudeValue().should('have.value', 5);
    galaxy.data.checkOriginOfNameValue().should('have.value', '');

    // Delete the galaxy
    pageActions.delete();
  });

});
