import { ApplicationPO } from "../../../application/e2e/action_group_test__god/cypress/support/ApplicationPO";
import { GodGalaxiesTable } from "../../../application/e2e/action_group_test__god/cypress/support/GodGalaxiesTable";
import { GodGalaxiesView } from "../../../application/e2e/action_group_test__god/cypress/support/GodGalaxiesView";
import { HeaderPO } from "../../../application/e2e/action_group_test__god/cypress/support/HeaderPO";
import { ViewCreature, ViewGalaxy, ViewPlanet } from "../../../application/e2e/action_group_test__god/cypress/support/Interfaces";
import { PageCreateGalaxiesForm } from "../../../application/e2e/action_group_test__god/cypress/support/godgalaxiestablePageCreateGalaxies";
import { ViewGalaxyStarsView } from "../../../application/e2e/action_group_test__god/cypress/support/ViewGalaxyStarsView";
import { ViewStarPlanetsView } from "../../../application/e2e/action_group_test__god/cypress/support/ViewStarPlanetsView";
import { TableCreateStarsForm } from "../../../application/e2e/action_group_test__god/cypress/support/godgalaxiesviewTableCreateStars";
import { TableCreatePlanetsForm } from "../../../application/e2e/action_group_test__god/cypress/support/viewgalaxystarsviewTableCreatePlanets";
import { ViewPlanetCreateCreatureForm } from "../../../application/e2e/action_group_test__god/cypress/support/viewstarplanetsviewViewPlanetCreateCreature";


describe('Test sort, filter and add on Creatures', () => {
  let application: ApplicationPO;
  let page: GodGalaxiesTable;
  let pageActions: HeaderPO;
  let createGalaxyForm: PageCreateGalaxiesForm;
  let galaxy: GodGalaxiesView;
  let galaxyStars: ViewGalaxyStarsView;
  let planets: ViewStarPlanetsView;
  let starCreator: TableCreateStarsForm;
  let planetCreator: TableCreatePlanetsForm;
  let creatureCreator: ViewPlanetCreateCreatureForm;
  const creatureProps: ViewCreature = { name: 'Creature1', id: 5 };
  const creature2Props: ViewCreature = { name: 'Creature2', id: 6 };

  before(() => {
    application = new ApplicationPO();
    page = new GodGalaxiesTable();
    pageActions = new HeaderPO();
    createGalaxyForm = new PageCreateGalaxiesForm();
    galaxy = new GodGalaxiesView();
    galaxyStars = new ViewGalaxyStarsView();
    planets = new ViewStarPlanetsView();
    starCreator = new TableCreateStarsForm();
    creatureCreator = new ViewPlanetCreateCreatureForm();
    planetCreator = new TableCreatePlanetsForm();
  });

  it('Test add new element', () => {
    application.visitRoot();
    application.visitGalaxies();

    const galaxyProps: ViewGalaxy = {
      name: 'AAsd-99',
      real: true,
      constellation: 'Maia Borealis',
      magnitude: 5,
      discovered: new Date('03/29/2023 03:11'),
    };

    pageActions.openCreateModal();

    createGalaxyForm.createPageCreateGalaxiesForm(galaxyProps);

    cy.wait(500);

    page.openGalaxiesByCellValue('AAsd-99');

    galaxy.data.getName().should('have.value', galaxyProps.name);
    galaxy.data.getReal().should('have.text', 'Yes');

    const starProps = { name: 'star' };
    starCreator.openDialog();
    starCreator.createTableCreateStarsForm(starProps);

    galaxy.data.getStarsRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', 'star')
      page.getCellContentForRow(items[0], 'name').click();
    });

    planetCreator.openDialog();

    const planetProps: ViewPlanet = { name: 'planet' };
    planetCreator.createTableCreatePlanetsForm(planetProps as ViewPlanet);

    galaxyStars.getPlanetsRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', 'planet');
      page.getCellContentForRow(items[0], 'name').click();
    });

    galaxyStars.planets.clickOnViewPlanetCreateLifeActionButton();

    cy.wait(500);

    planets.clickOnCreateCreature();
    creatureCreator.createViewPlanetCreateCreatureForm(creatureProps);
    planets.clickOnCreateCreature();
    creatureCreator.createViewPlanetCreateCreatureForm(creature2Props);
    cy.wait(1000);
  });

  it('Test sort and filter on list aggregations', () => {
    application.visitRoot();
    application.visitGalaxies();

    page.getRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    galaxy.data.getStarsRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    galaxyStars.getPlanetsRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').click();
    });

    planets.getCreaturesRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', creatureProps.name);
      page.getCellContentForRow(items[1], 'name').should('have.text', creature2Props.name);
    });

    planets.sortCreaturesBy('name');

    planets.getCreaturesRows().then((items) => {
      page.getCellContentForRow(items[0], 'name').should('have.text', creature2Props.name);
      page.getCellContentForRow(items[1], 'name').should('have.text', creatureProps.name);
    });

    for (let index = 0; index < 10; index++) {
      planets.clickOnCreateCreature();
      const creatureObj: ViewCreature = { name: `Creature${(index + 3).toString()}`, id: index + 7 };
      creatureCreator.createViewPlanetCreateCreatureForm(creatureObj);
    }

    planets.pageForwardCreaturesTable();

    planets.getCreaturesRows().then((items) => {
      expect(items.length).to.equal(1);
    });

    planets.pageBackCreaturesTable();

    planets.getCreaturesRows().then((items) => {
      expect(items.length).to.equal(10);
    });

    planets.clickOnDestroyLife();
    pageActions.pageBack();
    pageActions.pageBack();
    pageActions.delete();
  });
});
