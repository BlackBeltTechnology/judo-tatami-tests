import { ApplicationPO } from '../support/ApplicationPO';
import { GalaxiesPagePO } from '../support/GalaxiesPagePO';
import { GalaxyViewPagePO } from '../support/GalaxyViewPagePO';
import { HeaderPO } from '../support/HeaderPO';
import { CreateGalaxyModal } from '../support/CreateGalaxyModal';
import { PlanetPagePO } from '../support/PlanetPagePO';
import { Galaxy } from '../support/Interfaces';


describe('Test GalaxyViewPage values and edited values', () => {
  let application: ApplicationPO;
  let page: GalaxiesPagePO;
  let pageActions: HeaderPO;
  let galaxy: GalaxyViewPagePO;
  let createGalaxyModal: CreateGalaxyModal;
  let planet: PlanetPagePO;

  before(() => {
    application = new ApplicationPO();
    page = new GalaxiesPagePO();
    pageActions = new HeaderPO();
    galaxy = new GalaxyViewPagePO();
    createGalaxyModal = new CreateGalaxyModal();
    planet = new PlanetPagePO();
  });

  it('Open view galaxy page and values are fine', () => {
    application.visitGodGalaxies();

    page.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    galaxy.data.getGalaxyName().should('have.value', 'AG-20');
    galaxy.data.getRealValue().should('have.text', 'No');
    galaxy.data.getConsteallationValue().should('have.value', 'Maia Borealis');
    galaxy.data.getNakedEye().should('have.text', 'No');

    galaxy.stars.getStarsRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', 'star');
    });

    application.visitGodGalaxies();

    pageActions.openCreateModal();

    const galaxyProps: Galaxy = {
      name: 'AAsD-99',
      real: 'true',
      constellation: 'Maia Borealis',
      magnitude: 5,
      discovered: '03/29/2023 03:11',
      astronomerName: 'Neil deGrasse Tyson',
    };

    // Set galaxy attributes and click on create
    createGalaxyModal.createGalaxy(galaxyProps);
    cy.wait(500);
    application.visitGodGalaxies();
    cy.wait(1000);

    page.openGalaxy('AAsD-99');

    // Check values of created galaxy
    galaxy.data.getGalaxyName().should('have.value', galaxyProps.name);
    galaxy.data.getRealValue().should('have.text', 'Yes');
    galaxy.data.getConsteallationValue().should('have.value', galaxyProps.constellation);
    galaxy.data.getMagnitudeValue().should('have.value', galaxyProps.magnitude);
    galaxy.data.getNakedEye().should('have.text', 'Unknown');

    // Check that editing works for primitives
    const editProps = {
      name: 'Changed Name',
      real: 'true',
      constellation: 'Maia Borealis',
      magnitude: 10,
      discovered: '03/19/2023 03:11',
    };

    galaxy.data.editPrimitiveCells(editProps);
    pageActions.save();

    galaxy.data.getGalaxyName().should('have.value', editProps.name);
    galaxy.data.getRealValue().should('have.text', 'Yes');
    galaxy.data.getConsteallationValue().should('have.value', editProps.constellation);
    galaxy.data.getMagnitudeValue().should('have.value', editProps.magnitude);

    // Check for validation error
    cy.wait(1000);
    galaxy.data.triggerValidationError();
    pageActions.save();
    galaxy.data.getNameValidationError().should('have.text', 'Missing required attribute.');
    galaxy.data.getConstellationValidationError().should('have.text', 'Missing required attribute.');
    galaxy.data.resolveValidationError();
    pageActions.save();

    pageActions.delete();
    application.confirmDelete();
  });

  it('Check that derived fileds are disabled', () => {
    application.visitGodGalaxies();

    page.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    galaxy.stars.getStarsRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    planet.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    planet.getHabitable().should('have.class', 'Mui-disabled');
    planet.getInhabited().should('have.class', 'Mui-disabled');
    planet.getPeaceful().should('have.class', 'Mui-disabled');
  });
});
