import { ApplicationPO } from '../support/ApplicationPO';
import { HeaderPO } from '../support/HeaderPO';
import { ViewGalaxy } from '../support/Interfaces';
import { GodGalaxiesTable } from '../support/GodGalaxiesTable';
import { GodGalaxiesView } from '../support/GodGalaxiesView';
import { PageCreateGalaxiesForm } from '../support/godgalaxiestablePageCreateGalaxies';
import { ViewStarPlanetsView } from '../support/ViewStarPlanetsView';
import { ViewGalaxyStarsView } from '../support/ViewGalaxyStarsView';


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
    galaxy.stars = new ViewGalaxyStarsView();
  });

  it('Open view galaxy page and values are fine', () => {
    application.visitRoot();
    application.visitGalaxies();

    page.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    galaxy.data.getName().should('have.value', 'Acallaris');
    galaxy.data.getReal().should('have.text', 'No');
    galaxy.data.getConstellation().should('have.value', 'Eastern Diamond');
    galaxy.data.getNakedEye().should('have.text', 'No');

    galaxy.data.getStarsRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', 'star');
    });

    application.visitGalaxies();

    pageActions.openCreateModal();

    const galaxyProps: ViewGalaxy = {
      name: 'AAsD-99',
      real: true,
      constellation: 'Maia Borealis',
      magnitude: 5,
      discovered: '03/29/2023/03:11',
    };

    // Set galaxy attributes and click on create
    pageCreateGalaxyForm.createPageCreateGalaxiesForm(galaxyProps);
    cy.wait(500);
    application.closeSnackbar();
    application.visitGalaxies();
    cy.wait(1000);

    page.openGalaxies(galaxyProps);

    cy.wait(1000);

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
      discovered: '03/19/2023/03:11',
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

    cy.wait(500);

    pageActions.delete();
    application.confirmPageDelete();
  });

  it('Check that derived fileds are disabled', () => {
    application.visitRoot();
    application.visitGalaxies();

    page.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    galaxy.data.getStarsRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    galaxy.stars?.getPlanetsRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    planet.getHabitable().should('have.class', 'Mui-disabled');
    planet.getInhabited().should('have.class', 'Mui-disabled');
    planet.getPeaceful().should('have.class', 'Mui-disabled');
  });
});
