import { Planet } from "./Interfaces";

export class StarsPO {
  openCreatePlanetModal() {
    cy.get(
      '#CreateActionActionGroupTestGodActionGroupTestViewGalaxyStarsViewActionGroupTestGodActionGroupTestViewStarPlanetsTableCreate',
    ).click();
  }

  createPlanet(planet: Planet) {
    if(planet.name != undefined && planet.name != '') {
      cy.get('#TextInputActionGroupTestGodActionGroupTestViewStarPlanetsCreateDefaultFormName').type(planet.name);
    }
    cy.get(
      '#CreateActionActionGroupTestGodActionGroupTestViewGalaxyStarsViewActionGroupTestGodActionGroupTestViewStarPlanetsTableCreate-action-form-action-create',
    ).click();
  }
}
