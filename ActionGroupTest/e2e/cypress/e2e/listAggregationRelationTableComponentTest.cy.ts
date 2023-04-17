import { ApplicationPO } from '../support/ApplicationPO';
import { GalaxiesPagePO } from '../support/GalaxiesPagePO';
import { HeaderPO } from '../support/HeaderPO';
import { CreateGalaxyModal } from '../support/CreateGalaxyModal';
import { GalaxyViewPagePO } from '../support/GalaxyViewPagePO';
import { PlanetPagePO } from '../support/PlanetPagePO';
import { StarsPO } from '../support/StarsPO';

describe('Test sort, filter and add on Creatures', () => {
  let application;
  let page;
  let pageActions;
  let createGalaxyModal;
  let galaxy;
  let star;
  let planet;
  const creatureProps = { name: 'Creature1' };
  const creature2Props = { name: 'Creature2', id: 6 };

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
      magnitude: 5,
      discovered: '03/29/2023 03:11',
    };

    createGalaxyModal.createGalaxy(galaxyProps);
    const starProps = { name: 'star' };
    galaxy.stars.createStar(starProps);

    galaxy.stars.getStarsRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    star.openCreatePlanetModal();

    const planetProps = { name: 'planet' };
    star.createPlanet(planetProps);

    planet.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    planet.clickOnCreateLife();

    planet.creatures.createCreature(creatureProps);
    planet.creatures.createCreature(creature2Props);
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
      page.getCellContentForRow(items[0], 'name').should('have.text', creatureProps.name);
      page.getCellContentForRow(items[1], 'name').should('have.text', creature2Props.name);
    });

    planet.creatures.sortByName();

    planet.creatures.getRowsOfCreatures().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', creature2Props.name);
      page.getCellContentForRow(items[1], 'name').should('have.text', creatureProps.name);
    });

    for (let index = 0; index < 25; index++) {
      const creatureObj = { name: `Creature${(index + 3).toString()}` };
      planet.creatures.createCreature(creatureObj);
    }

    planet.creatures.setRowPerPage(25);
    planet.creatures.pageForward();

    planet.creatures.getRowsOfCreatures().then((items) => {
      expect(items.length).to.equal(2);
    });

    planet.creatures.pageBackward();

    planet.creatures.getRowsOfCreatures().then((items) => {
      expect(items.length).to.equal(25);
    });

    planet.clickOnDestroyLife();
    cy.go('back');
    pageActions.delete();
    pageActions.delete();
  });
});
