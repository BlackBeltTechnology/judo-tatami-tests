export class StarsPO {
    
    openCreatePlanetModal(){
      cy.get('#CreateActionActionGroupTestGodActionGroupTestViewGalaxyStarsViewActionGroupTestGodActionGroupTestViewStarPlanetsTableCreate').click();
    }
  
    createPlanet(name) {
      cy.get('#TextInputActionGroupTestGodActionGroupTestViewStarPlanetsCreateDefaultFormName').type(name);
      cy.get('#CreateActionActionGroupTestGodActionGroupTestViewGalaxyStarsViewActionGroupTestGodActionGroupTestViewStarPlanetsTableCreate-action-form-action-create').click();
    }
}
