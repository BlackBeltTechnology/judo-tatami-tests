import { ApplicationPO } from '../../../application/e2e/action_group_test__god/cypress/support/ApplicationPO';
import { HeaderPO } from '../../../application/e2e/action_group_test__god/cypress/support/HeaderPO';
import { ViewGalaxy } from '../../../application/e2e/action_group_test__god/cypress/support/Interfaces';
import { GodGalaxiesTable } from '../../../application/e2e/action_group_test__god/cypress/support/GodGalaxiesTable';
import { GodGalaxiesView } from '../../../application/e2e/action_group_test__god/cypress/support/GodGalaxiesView';
import { PageCreateGalaxiesForm } from '../../../application/e2e/action_group_test__god/cypress/support/godgalaxiestablePageCreateGalaxies';
import { ViewStarPlanetsView } from '../../../application/e2e/action_group_test__god/cypress/support/ViewStarPlanetsView';


describe('Test GalaxyViewPage values and edited values', () => {
  let application: ApplicationPO;
  let page: GodGalaxiesTable;
  let pageActions: HeaderPO;
  let galaxy: GodGalaxiesView;
  let pageCreateGalaxyForm: PageCreateGalaxiesForm;
  let planet: ViewStarPlanetsView;

  before(() => {
    application = new ApplicationPO();
    page = new GodGalaxiesTable();
    pageActions = new HeaderPO();
    galaxy = new GodGalaxiesView();
    pageCreateGalaxyForm = new PageCreateGalaxiesForm();
    planet = new ViewStarPlanetsView();
  });

  it('Open view galaxy page and values are fine', () => {
    cy.visit('https://tatami-tests.judo.technology/ActionGroupTest/actiongrouptest__god/');
    application.visitGalaxies();

    page.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    galaxy.data.getName().should('have.value', 'Acallaris');
    galaxy.data.getReal().should('have.text', 'No');
    galaxy.data.getConstellation().should('have.value', 'Eastern Diamond');
    galaxy.data.getNakedEye().should('have.text', 'No');

    galaxy.data.getStarsRows().then((items) => {
      page.getCellContentForRow(items[3], 'name').should('have.text', 'star');
    });

    application.visitGalaxies();

    pageActions.openCreateModal();

    const galaxyProps: ViewGalaxy = {
      name: 'AAsD-99',
      real: true,
      constellation: 'Maia Borealis',
      magnitude: 5,
      discovered: new Date('03/29/2023 03:11'),
    };

    // Set galaxy attributes and click on create
    pageCreateGalaxyForm.createPageCreateGalaxiesForm(galaxyProps);
    cy.wait(500);
    application.closeSnackbar();
    application.visitGalaxies();
    cy.wait(1000);

    page.openGalaxiesByCellValue('AAsD-99');

    // Check values of created galaxy
    galaxy.data.getName().should('have.value', galaxyProps.name);
    galaxy.data.getReal().should('have.text', 'Yes');
    galaxy.data.getConstellation().should('have.value', galaxyProps.constellation);
    galaxy.data.getMagnitude().should('have.value', galaxyProps.magnitude);
    galaxy.data.getNakedEye().should('have.text', 'Unknown');

    // Check that editing works for primitives
    const editProps: ViewGalaxy = {
      name: 'Changed Name',
      real: true,
      constellation: 'Maia Borealis',
      magnitude: 10,
      discovered: new Date('03/19/2023 03:11'),
    };

    galaxy.data.editPrimitiveCells(editProps);
    pageActions.save();
    application.closeSnackbar();

    galaxy.data.getName().should('have.value', editProps.name);
    galaxy.data.getReal().should('have.text', 'Yes');
    galaxy.data.getConstellation().should('have.value', editProps.constellation);
    galaxy.data.getMagnitude().should('have.value', editProps.magnitude);

    // Check for validation error
    cy.wait(1000);

    galaxy.data.getName().clear();

    pageActions.save();
    application.getErrorMessage().should('have.text', 'Please make sure all fields are filled in correctly.');
    galaxy.data.editPrimitiveCells(editProps);
    pageActions.save();

    cy.wait(2000);

    pageActions.delete();
  });

  it('Check that derived fileds are disabled', () => {
    cy.visit('https://tatami-tests.judo.technology/ActionGroupTest/actiongrouptest__god/');
    application.visitGalaxies();

    page.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    galaxy.data.getStarsRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    galaxy.stars.getPlanetsRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    planet.getHabitable().should('have.class', 'Mui-disabled');
    planet.getInhabited().should('have.class', 'Mui-disabled');
    planet.getPeaceful().should('have.class', 'Mui-disabled');
  });
});
