import { ApplicationPO } from '../support/ApplicationPO';
import { GalaxiesPagePO } from '../support/GalaxiesPagePO';
import { HeaderPO } from '../support/HeaderPO';
import { CreateGalaxyModal } from '../support/CreateGalaxyModal';
import { GalaxyViewPagePO } from '../support/GalaxyViewPagePO';
import { StarsPO } from '../support/StarsPO';
import { PlanetPagePO } from '../support/PlanetPagePO';

describe('GodGalaxies', () => {
  let application;
  let page;
  let pageActions;
  let createGalaxyModal;
  let galaxy;
  let star;
  let planet;

  before(() => {
    application = new ApplicationPO();
    page = new GalaxiesPagePO();
    pageActions = new HeaderPO();
    createGalaxyModal = new CreateGalaxyModal();
    galaxy = new GalaxyViewPagePO();
    star = new StarsPO();
    planet = new PlanetPagePO();
  });

  it('Test add new element', () => {
    application.visitGodGalaxies();
    pageActions.openCreateModal();

    const galaxyProps = {
      name: 'AAsd-99', 
      real: 'true', 
      constellation: 'Maia Borealis', 
      nakedEye: ' ', 
      magnitude: 5, 
      originOfName: '', 
      discovered: '03/29/2023 03:11', 
      astronomerName: ''
    };

    createGalaxyModal.createGalaxy(galaxyProps);
    galaxy.stars.createStar('star');

    galaxy.stars.getStarsRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    //star per pages
    cy.wait(1000);
    star.openCreatePlanetModal();
    cy.wait(1000);
    star.createPlanet('planet');
    cy.wait(1000);

    planet.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    planet.clickOnCreateLife();

    planet.creatures.createCreatures({name: 'Creature1'});
    const creatureProps = {name: 'Creature2', id: 7};
    planet.creatures.createCreatures(creatureProps);
    cy.wait(1000);

  });

  it('Test sort and filter on list aggregations', () => {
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

    planet.creatures.getRowsOfCreatures().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', 'Creature1');
      page.getCellContentForRow(items[1], 'name').should('have.text', 'Creature2');
    });
    planet.creatures.sortByName();
    cy.wait(500);
    planet.creatures.getRowsOfCreatures().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', 'Creature2');
      page.getCellContentForRow(items[1], 'name').should('have.text', 'Creature1');
    });

    cy.wait(1000);
    planet.clickOnDestroyLife();
    cy.wait(500);
    cy.go('back');
    cy.wait(500);
    pageActions.delete();
    cy.wait(500);
    pageActions.delete();
  });

});
