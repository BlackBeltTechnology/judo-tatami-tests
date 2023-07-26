import { ApplicationPO } from "../../../application/e2e/action_group_test__god/cypress/support/ApplicationPO";
import { GodGalaxiesTable } from "../../../application/e2e/action_group_test__god/cypress/support/GodGalaxiesTable";
import { GodGalaxiesView } from "../../../application/e2e/action_group_test__god/cypress/support/GodGalaxiesView";
import { HeaderPO } from "../../../application/e2e/action_group_test__god/cypress/support/HeaderPO";
import { ViewAstronomer, ViewGalaxy } from "../../../application/e2e/action_group_test__god/cypress/support/Interfaces";
import { ViewGalaxyAstronomerView } from "../../../application/e2e/action_group_test__god/cypress/support/ViewGalaxyAstronomerView";
import { PageCreateGalaxiesForm } from "../../../application/e2e/action_group_test__god/cypress/support/godgalaxiestablePageCreateGalaxies";
import { Astronomer } from "../support/Interfaces";


describe('Edit astronomer', () => {
  let application: ApplicationPO;
  let page: GodGalaxiesTable;
  let pageActions: HeaderPO;
  let galaxy: GodGalaxiesView;
  let createGalaxyForm: PageCreateGalaxiesForm;
  let astronomer : ViewGalaxyAstronomerView;

  before(() => {
    application = new ApplicationPO();
    page = new GodGalaxiesTable();
    pageActions = new HeaderPO();
    galaxy = new GodGalaxiesView();
    createGalaxyForm = new PageCreateGalaxiesForm();
    astronomer = new ViewGalaxyAstronomerView();
  });

  it('Edit astronomers data', () => {
    application.visitRoot();
    application.visitGalaxies();

    //pageActions.openCreateModal();
    const galaxyProps: ViewGalaxy = {
      name: 'AAsd-99',
      constellation: 'Maia Borealis',
    };
    
    //createGalaxyForm.createPageCreateGalaxiesForm(galaxyProps);
    
    cy.wait(500);

    page.openGalaxiesByCellValue('Acallaris');

    cy.wait(500);
    galaxy.data.getName().should('have.value', 'Acallaris');
    galaxy.data.getastronomerLink().should('have.value', 'Jocelyn Bell Burnell');
    galaxy.data.clickOnEditastronomer();
    cy.wait(1000);
    
    const astronomerProps: ViewAstronomer = {name: 'Max TegMark Edited'};
    astronomer.editPrimitiveCells(astronomerProps);
    pageActions.save();
    astronomer.getName().should('have.value', 'Max TegMark Edited');
    //astronomer.getborn().should('have.value', '1950-01-08');
    pageActions.pageBack();
    galaxy.data.getastronomerLink().should('have.value', 'Max TegMark Edited');

    const restoreAstronomerProps: ViewAstronomer = {name: 'Max TegMark'};
    galaxy.data.clickOnEditastronomer();
    astronomer.editPrimitiveCells(restoreAstronomerProps);
    cy.wait(1000);
    pageActions.save();
    pageActions.pageBack();
    galaxy.data.getastronomerLink().should('have.value', 'Max TegMark');
    pageActions.delete();
  });
});
