import { ApplicationPO } from '../support/ApplicationPO';
import { GalaxiesPagePO, viewGalaxy } from '../support/GalaxiesPagePO';
import { HeaderPO } from '../support/HeaderPO';
describe('GodGalaxies', () => {
  let application;
  let page;

  before(() => {
    application = new ApplicationPO();
    page = new GalaxiesPagePO();
  });

  it('Test sort and filter on list aggregations', () => {
    application.visitGodGalaxies();
    header.openCreateModal();
    createGalaxyModal.createGalaxyWithStarForTest();
    stars.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });
    //star per pages
    cy.wait(1000);
    stars.openCreatePlanetModal();
    cy.wait(1000);
    stars.createPlanet('planet');
    cy.wait(1000);
    page.planet.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });
    page.planet.clickOnCreateLife();
    page.planet.createCreatures();
    cy.wait(500);
    page.planet.getRowsOfCreatures().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', 'Creature1');
      page.getCellContentForRow(items[1], 'name').should('have.text', 'Creature2');
    });
    page.planet.sortByName();
    cy.wait(500);
    page.planet.getRowsOfCreatures().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', 'Creature2');
      page.getCellContentForRow(items[1], 'name').should('have.text', 'Creature1');
    });
    cy.wait(2000);
    page.planet.clickOnDestroyLife();
    cy.go('back');
    header.delete();
  });

});
