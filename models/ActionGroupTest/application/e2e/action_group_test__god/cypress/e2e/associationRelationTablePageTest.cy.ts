import { ApplicationPO } from "../support/ApplicationPO";
import { GodGalaxiesTable } from "../support/GodGalaxiesTable";
import { GodGalaxiesView } from "../support/GodGalaxiesView";
import { HeaderPO } from "../support/HeaderPO";
import { ViewGalaxy } from "../support/Interfaces";
import { PageCreateGalaxiesForm } from "../support/godgalaxiestablePageCreateGalaxies";
import { ViewGalaxyMatterTable } from "../support/ViewGalaxyMatterTable";


describe('Test galaxy matters values and actions', () => {
  let application: ApplicationPO;
  let page: GodGalaxiesTable;
  let pageAction: HeaderPO;
  let galaxy: GodGalaxiesView;
  let createGalaxyForm: PageCreateGalaxiesForm;

  before(() => {
    application = new ApplicationPO();
    page = new GodGalaxiesTable();
    pageAction = new HeaderPO();
    galaxy = new GodGalaxiesView();
    createGalaxyForm = new PageCreateGalaxiesForm();
    galaxy.matterTable = new ViewGalaxyMatterTable();
  });

  it('Open matters view and loads data', () => {
    application.visitRoot();
    application.visitGalaxies();

    // Check a galaxy default values coming form backend
    page.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });
    cy.wait(500);
    galaxy.data.clickOnButtonNavigateMatterActionButton();

    cy.wait(500);

    galaxy.matterTable?.getRows().then((items) => {
      galaxy.matterTable?.getCellContentForRow(items[0], 'type').should('have.text', 'intergalacticDust');
      galaxy.matterTable?.getCellContentForRow(items[0], 'mass').should('have.text', 85);
      galaxy.matterTable?.getCellContentForRow(items[1], 'type').should('have.text', 'interstellarMedium');
      galaxy.matterTable?.getCellContentForRow(items[1], 'mass').should('have.text', 123);
    });
  });

  it('Open matters view and sort', () => {
    application.visitRoot();
    application.visitGalaxies();

    page.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });
    cy.wait(500);
    galaxy.data.clickOnButtonNavigateMatterActionButton();
    galaxy.matterTable?.sortBy('mass');
    galaxy.matterTable?.sortBy('mass');
    cy.wait(500);
    galaxy.matterTable?.getRows().then((items) => {
      galaxy.matterTable?.getCellContentForRow(items[0], 'type').should('have.text', 'dark');
      galaxy.matterTable?.getCellContentForRow(items[0], 'mass').should('have.text', '5,678');
      galaxy.matterTable?.getCellContentForRow(items[1], 'type').should('have.text', 'interstellarMedium');
      galaxy.matterTable?.getCellContentForRow(items[1], 'mass').should('have.text', 123);
    });
    galaxy.matterTable?.sortBy('mass');
  });

  it('Open matters view and filter', () => {
    application.visitRoot();
    application.visitGalaxies();

    cy.wait(500);
    page.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    // numeric types (eq, lt, gt, gte, lte)
    cy.wait(500);
    galaxy.data.clickOnButtonNavigateMatterActionButton();
    cy.wait(500);
    galaxy.matterTable?.openFilterDialog();
    galaxy.matterTable?.filterMass(85, 'equal', 0);
    galaxy.matterTable?.applyFilter();
    cy.wait(500);
    galaxy.matterTable?.getRows().then((items) => {
      galaxy.matterTable?.getCellContentForRow(items[0], 'type').should('have.text', 'intergalacticDust');
      galaxy.matterTable?.getCellContentForRow(items[0], 'mass').should('have.text', 85);
    });
    galaxy.matterTable?.clearAllFilter();
    cy.wait(500);

    galaxy.matterTable?.filterMass(123, 'lessThan', 0);
    galaxy.matterTable?.applyFilter();
    cy.wait(500);
    galaxy.matterTable?.getRows().then((items) => {
      galaxy.matterTable?.getCellContentForRow(items[0], 'type').should('have.text', 'intergalacticDust');
      galaxy.matterTable?.getCellContentForRow(items[0], 'mass').should('have.text', 85);
    });
    galaxy.matterTable?.clearAllFilter();

    cy.wait(500);
    galaxy.matterTable?.filterMass(85, 'greaterThan', 0);
    galaxy.matterTable?.applyFilter();
    cy.wait(500);
    galaxy.matterTable?.getRows().then((items) => {
      galaxy.matterTable?.getCellContentForRow(items[0], 'type').should('have.text', 'interstellarMedium');
      galaxy.matterTable?.getCellContentForRow(items[0], 'mass').should('have.text', 123);
    });
    galaxy.matterTable?.clearAllFilter();

    cy.wait(500);
    galaxy.matterTable?.filterMass(123, 'lessOrEqual', 0);
    galaxy.matterTable?.applyFilter();
    cy.wait(500);
    galaxy.matterTable?.getRows().then((items) => {
      galaxy.matterTable?.getCellContentForRow(items[1], 'type').should('have.text', 'interstellarMedium');
      galaxy.matterTable?.getCellContentForRow(items[1], 'mass').should('have.text', 123);
    });
    galaxy.matterTable?.clearAllFilter();

    cy.wait(500);
    galaxy.matterTable?.filterMass(85, 'greaterOrEqual', 0);
    galaxy.matterTable?.applyFilter();
    cy.wait(500);
    galaxy.matterTable?.getRows().then((items) => {
      galaxy.matterTable?.getCellContentForRow(items[0], 'type').should('have.text', 'intergalacticDust');
      galaxy.matterTable?.getCellContentForRow(items[0], 'mass').should('have.text', 85);
    });
    galaxy.matterTable?.clearAllFilter();
  });

  it('Test Add and Remove works', () => {
    application.visitRoot();
    application.visitGalaxies();

    pageAction.openCreateModal();

    const galaxyProps: ViewGalaxy = {
      name: 'AAsd-99',
      real: true,
      constellation: 'Maia Borealis',
      discovered: '03/29/2023/03:11',
    };

    // Set galaxy attributes and clcik on create
    createGalaxyForm.createPageCreateGalaxiesForm(galaxyProps);
    cy.wait(1000);
    page.openGalaxies(galaxyProps);
    galaxy.data.getName().should('have.value', galaxyProps.name);
    galaxy.data.getReal().should('have.text', 'Yes');

    cy.wait(500);
    galaxy.data.clickOnButtonNavigateMatterActionButton();
    // Check that add and remove works
    galaxy.matterTable?.addToListOfViewGalaxyMatterTable(1);

    galaxy.matterTable?.getRows().then((items) => {
      galaxy.matterTable?.getCellContentForRow(items[0], 'type').should('have.text', 'intergalacticDust');
      galaxy.matterTable?.getCellContentForRow(items[0], 'mass').should('have.text', 85);
    });
    galaxy.matterTable?.RowRemoveFromListOfViewGalaxyMatterTable(0);
    cy.go('back');
    pageAction.delete();
    application.confirmPageDelete();
  });
});
