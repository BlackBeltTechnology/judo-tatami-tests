import { ApplicationPO } from '../support/ApplicationPO';
import { GalaxiesPagePO } from '../support/GalaxiesPagePO';

describe('GodGalaxies', () => {
  let application;
  let page;

  before(() => {
    application = new ApplicationPO();
    page = new GalaxiesPagePO();
  });

  it('Open create galaxy page', () => {
    application.visitGodGalaxies();

    // Open create galaxy form
    page.create.open();

    // Check default values
    page.create.nameDefaultValue().should('have.value', '');
    page.create.realDefaultValue().should('have.text', 'Unknown');
    page.create.magnitudeDefaultValue().should('have.value', '');
    let date = new Date().toLocaleString('en-US', {year: 'numeric', month: '2-digit', day: '2-digit', hour: '2-digit', minute: '2-digit'});
    let splittedDate = date.split(',');
    date = splittedDate[0] + splittedDate[1];
    page.create.discoveredDefaultValue().should('have.value', date);
    page.create.astronomerDefaultValue().should('have.value', '');

    // Click on create and expect validation errors
    page.create.clickCreateWithUnfilledMandatoryAtributes();
    page.create.getNameFieldError().should('have.text', 'Missing required attribute.');
    page.create.getConstellationFieldError().should('have.text', 'Missing required attribute.');
    page.create.closeErrorsSnackBar();

    // Set galaxy attributes and clcik on create
    page.create.createGalaxy();

    // Check values of created galaxy
    page.getPageTitle().should('have.text', 'AsD-99');
    page.create.checkGalaxyName().should('have.value', 'AsD-99');
    page.create.checkRealValue().should('have.text', 'Yes');
    page.create.checkConsteallationValue().should('have.value', 'Maia Borealis');
    page.create.checkMagnitudeValue().should('have.value', 5);
    page.create.checkOriginOfNameValue().should('have.value', '');

    // Delete the galaxy
    page.create.deleteGalaxy();
  });

});