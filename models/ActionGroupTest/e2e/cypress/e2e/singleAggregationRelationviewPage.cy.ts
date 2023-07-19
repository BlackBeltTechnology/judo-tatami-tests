import { ApplicationPO } from "../../../application/e2e/action_group_test__god/cypress/support/ApplicationPO";
import { GodGalaxiesTable } from "../../../application/e2e/action_group_test__god/cypress/support/GodGalaxiesTable";
import { GodGalaxiesView } from "../../../application/e2e/action_group_test__god/cypress/support/GodGalaxiesView";
import { HeaderPO } from "../../../application/e2e/action_group_test__god/cypress/support/HeaderPO";
import { ViewGalaxy } from "../../../application/e2e/action_group_test__god/cypress/support/Interfaces";
import { PageCreateGalaxiesForm } from "../../../application/e2e/action_group_test__god/cypress/support/PageCreateGalaxies";


describe('Edit astronomer', () => {
  let application: ApplicationPO;
  let page: GodGalaxiesTable;
  let pageActions: HeaderPO;
  let galaxy: GodGalaxiesView;
  let createGalaxyForm: PageCreateGalaxiesForm;

  before(() => {
    application = new ApplicationPO();
    page = new GodGalaxiesTable();
    pageActions = new HeaderPO();
    galaxy = new GodGalaxiesView();
    createGalaxyForm = new PageCreateGalaxiesForm();
  });

  it('Edit astronomers data', () => {
    application.visitGalaxies();

    pageActions.openCreateModal();
    const galaxyProps: ViewGalaxy = {
      name: 'AAsd-99',
      constellation: 'Maia Borealis',
    };

    createGalaxyForm.createPageCreateGalaxiesForm(galaxyProps);

    cy.wait(500);
    galaxy.data.getName().should('have.value', galaxyProps.name);
    galaxy.data.getastronomerLink().should('have.value', 'Max TegMark - 1950-01-10');
    galaxy.data.clickOnEditastronomer();
    cy.wait(1000);  
    
    const astronomerProps = {name: 'Max TegMark Edited', dateOfBirth: '01/08/1950'};
    galaxy.astronomer.editPrimitiveCells(astronomerProps);
    pageActions.save();
    galaxy.astronomer.getName().should('have.value', 'Max TegMark Edited');
    galaxy.astronomer.getbornSwitch().should('have.value', '01/08/1950');
    pageActions.pageBack();
    galaxy.data.getastronomerLink().should('have.value', 'Max TegMark Edited - 1950-01-08');

    const restoreAstronomerProps = {name: 'Max TegMark', dateOfBirth: '01/10/1950'};
    galaxy.data.getastronomerLink().click();
    galaxy.astronomer.editPrimitiveCells(restoreAstronomerProps);
    cy.wait(1000);
    pageActions.save();
    pageActions.pageBack();
    galaxy.data.getastronomerLink().should('have.value', 'Max TegMark - 1950-01-10');
    pageActions.delete();
    application.confirmDelete();
  });
});
