import { ApplicationPO } from '../support/ApplicationPO';
import { CreateGalaxyModal } from '../support/CreateGalaxyModal';
import { GalaxiesPagePO } from '../support/GalaxiesPagePO';
import { Galaxy } from '../support/Interfaces';
import { GalaxyViewPagePO } from '../support/GalaxyViewPagePO';
import { HeaderPO } from '../support/HeaderPO';

describe('Test create galaxy modal', () => {
  let application: ApplicationPO;
  let page: GalaxiesPagePO;
  let pageActions: HeaderPO;
  let createGalaxyModal: CreateGalaxyModal;
  let galaxy: GalaxyViewPagePO;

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
    pageActions.openCreateModal();

    // Check default values
    createGalaxyModal.nameDefaultValue().should('have.value', '');
    createGalaxyModal.realDefaultValue().should('have.text', 'Unknown');
    createGalaxyModal.magnitudeDefaultValue().should('have.value', '');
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
    createGalaxyModal.discoveredDefaultValue().should('have.value', date);
    createGalaxyModal.astronomerDefaultValue().should('have.value', '');

    // Click on create and expect validation errors
    createGalaxyModal.createGalaxy({});
    createGalaxyModal.getNameFieldError().should('have.text', 'Missing required attribute.');
    createGalaxyModal.getConstellationFieldError().should('have.text', 'Missing required attribute.');
    createGalaxyModal.closeErrorsSnackBar();

    // Set galaxy attributes and clcik on create

    const galaxyProps: Galaxy = {
      name: 'AsD-99',
      real: 'true',
      constellation: 'Maia Borealis',
      magnitude: 5,
      discovered: '03/19/2023 03:11',
    };

    createGalaxyModal.createGalaxy(galaxyProps);

    // Check values of created galaxy
    page.getPageTitle().should('have.text', galaxyProps.name);
    galaxy.data.getGalaxyName().should('have.value', galaxyProps.name);
    galaxy.data.getRealValue().should('have.text', 'Yes');
    galaxy.data.getConsteallationValue().should('have.value', galaxyProps.constellation);
    galaxy.data.getMagnitudeValue().should('have.value', galaxyProps.magnitude);
    galaxy.data.getOriginOfNameValue().should('have.value', '');

    // Delete the galaxy
    pageActions.delete();
    application.confirmDelete();
  });
});
