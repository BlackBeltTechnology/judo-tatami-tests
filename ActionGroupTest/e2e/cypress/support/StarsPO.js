export class StarsPO {
    getStars() {
      return cy.get('#TableActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroupLabelWrapperGroupStarsLabelWrapperStars');
    }

    getStarsRows() {
      return cy.get('#TableActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroupLabelWrapperGroupStarsLabelWrapperStars .MuiDataGrid-virtualScrollerRenderZone > .MuiDataGrid-row');
    }

    openCreatePlanetModal(){
      cy.get('#CreateActionActionGroupTestGodActionGroupTestViewGalaxyStarsViewActionGroupTestGodActionGroupTestViewStarPlanetsTableCreate').click();
    }

    createPlanet(name) {
      cy.get('#TextInputActionGroupTestGodActionGroupTestViewStarPlanetsCreateDefaultFormName').type(name);
      cy.get('#CreateActionActionGroupTestGodActionGroupTestViewGalaxyStarsViewActionGroupTestGodActionGroupTestViewStarPlanetsTableCreate-action-form-action-create').click();
    }
}