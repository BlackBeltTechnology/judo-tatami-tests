import { ApplicationPO } from "../../../application/e2e/action_group_test__god/cypress/support/ApplicationPO";
import { GodGalaxiesTable } from "../../../application/e2e/action_group_test__god/cypress/support/GodGalaxiesTable";
import { GodGalaxiesView } from "../../../application/e2e/action_group_test__god/cypress/support/GodGalaxiesView";
import { HeaderPO } from "../../../application/e2e/action_group_test__god/cypress/support/HeaderPO";
import { ViewGalaxy } from "../../../application/e2e/action_group_test__god/cypress/support/Interfaces";
import { PageCreateGalaxiesForm } from "../../../application/e2e/action_group_test__god/cypress/support/godgalaxiestablePageCreateGalaxies";


describe('Test create galaxy modal', () => {
  let application: ApplicationPO;
  let page: GodGalaxiesTable;
  let pageActions: HeaderPO;
  let createGalaxyModal: PageCreateGalaxiesForm;
  let galaxy: GodGalaxiesView;

  before(() => {
    application = new ApplicationPO();
    page = new GodGalaxiesTable();
    pageActions = new HeaderPO();
    createGalaxyModal = new PageCreateGalaxiesForm();
    galaxy = new GodGalaxiesView();
  });

  it('Create a Galaxy', () => {
    cy.visit('https://tatami-tests.judo.technology/ActionGroupTest/actiongrouptest__god/');
    application.visitGalaxies();

    // Open create galaxy form
    pageActions.openCreateModal();

    // Check default values
    createGalaxyModal.getName().should('have.value', '');
    createGalaxyModal.getReal().should('have.text', 'Unknown');
    createGalaxyModal.getMagnitude().should('have.value', '');
    let date = new Date().toLocaleString('en-US', {
      year: 'numeric',
      month: '2-digit',
      day: '2-digit',
      hour: '2-digit',
      minute: '2-digit',
      hour12: false,
    });
    let splittedDate = date.split(',');
    date = splittedDate[0] + splittedDate[1];
    createGalaxyModal.getDiscovered().should('have.value', date);
    createGalaxyModal.getastronomerLink().should('have.value', '');

    // Click on create and expect validation errors
    createGalaxyModal.createPageCreateGalaxiesForm({} as ViewGalaxy);
    application.getErrorMessage().should('have.text', 'Please make sure all fields are filled in correctly.');

    // Set galaxy attributes and clcik on create

    const galaxyProps: ViewGalaxy = {
      name: 'AAsD-99',
      real: true,
      constellation: 'Maia Borealis',
      magnitude: 5,
      discovered: new Date('03/19/2023 03:11'),
    };

    createGalaxyModal.createPageCreateGalaxiesForm(galaxyProps);
    page.openGalaxiesByCellValue('AAsD-99');

    // Check values of created galaxy
    page.getPageTitle().should('have.text', galaxyProps.name);
    galaxy.data.getName().should('have.value', galaxyProps.name);
    galaxy.data.getReal().should('have.text', 'Yes');
    galaxy.data.getConstellation().should('have.value', galaxyProps.constellation);
    galaxy.data.getMagnitude().should('have.value', galaxyProps.magnitude);
    galaxy.data.getOriginOfName().should('have.value', '');

    // Delete the galaxy
    pageActions.delete();
  });
});
