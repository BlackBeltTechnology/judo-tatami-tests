export class StarsPO {
  openCreatePlanetModal() {
    cy.get(
      '#CreateActionActionGroupTestGodActionGroupTestViewGalaxyStarsViewActionGroupTestGodActionGroupTestViewStarPlanetsTableCreate',
    ).click();
  }

  createPlanet(planet) {
    cy.get('#TextInputActionGroupTestGodActionGroupTestViewStarPlanetsCreateDefaultFormName').type(planet.name);
    cy.get(
      '#CreateActionActionGroupTestGodActionGroupTestViewGalaxyStarsViewActionGroupTestGodActionGroupTestViewStarPlanetsTableCreate-action-form-action-create',
    ).click();
  }
}
