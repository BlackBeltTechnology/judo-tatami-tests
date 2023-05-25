import { ApplicationPO } from '../support/ApplicationPO';
import { GalaxiesPagePO } from '../support/GalaxiesPagePO';
import { HeaderPO } from '../support/HeaderPO';
import { CreateGalaxyModal } from '../support/CreateGalaxyModal';
import { GalaxyViewPagePO } from '../support/GalaxyViewPagePO';
import { PlanetPagePO } from '../support/PlanetPagePO';
import { StarsPO } from '../support/StarsPO';
import { Creature, Galaxy } from '../support/Interfaces';

describe('Test sort, filter and add on Creatures', () => {
  let application: ApplicationPO;
  let page: GalaxiesPagePO;
  let pageActions: HeaderPO;
  let createGalaxyModal: CreateGalaxyModal;
  let galaxy: GalaxyViewPagePO;
  let star: StarsPO;
  let planet: PlanetPagePO;
  const creatureProps: Creature = { name: 'Creature1' };
  const creature2Props: Creature = { name: 'Creature2', id: 6 };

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

    const galaxyProps: Galaxy = {
      name: 'AAsd-99',
      real: 'true',
      constellation: 'Maia Borealis',
      magnitude: 5,
      discovered: '03/29/2023 03:11',
    };

    createGalaxyModal.createGalaxy(galaxyProps);

    galaxy.data.getGalaxyName().should('have.value', galaxyProps.name);
    galaxy.data.getRealValue().should('have.text', 'Yes');

    const starProps = { name: 'star' };
    galaxy.stars.createStar(starProps);

    galaxy.stars.getStarsRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', 'star')
      page.getCellContentForRow(items[0], 'name').click();
    });

    star.openCreatePlanetModal();

    const planetProps = { name: 'planet' };
    star.createPlanet(planetProps);

    planet.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', 'planet');
      page.getCellContentForRow(items[0], 'name').click();
    });

    planet.clickOnCreateLife();

    planet.creatures.createCreature(creatureProps);
    planet.creatures.createCreature(creature2Props);
    cy.wait(500);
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
      const creatureObj: Creature = { name: `Creature${(index + 3).toString()}`, id: index + 7 };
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
    pageActions.pageBack();
    pageActions.delete();
    application.confirmDelete();
    pageActions.delete();
    application.confirmDelete();
  });
});
