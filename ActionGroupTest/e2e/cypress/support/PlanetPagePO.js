export class PlanetPagePO {
    creatures = new Creatures();

    getRows() {
      return cy.get('#TableActionGroupTestGodActionGroupTestViewGalaxyStarsViewDefaultViewPlanetsLabelWrapperPlanets .MuiDataGrid-virtualScrollerRenderZone > .MuiDataGrid-row');
    }

    clickOnCreateLife() {
      cy.get('#CallOperationActionActionGroupTestGodActionGroupTestViewStarPlanetsViewActionGroupTestGodActionGroupTestViewPlanetCreateLifeButtonCallOperation').click();
    }

    clickOnDestroyLife() {
      cy.get('#ButtonActionGroupTestGodActionGroupTestViewStarPlanetsViewDefaultViewGroupActionGroupDestroyLife').click();
    }

}

export class Creatures {

    clickOnCreateCreatures() {
      cy.get('#ButtonActionGroupTestGodActionGroupTestViewStarPlanetsViewDefaultViewGroupActionGroupCreateCreature').click();
    }

    getDefaultId() {
      return cy.get('#NumericInputActionGroupTestGodActionGroupTestViewPlanetCreateCreatureInputDefaultFormId');
    }

    getDefaultName() {
      return cy.get('#TextInputActionGroupTestGodActionGroupTestViewPlanetCreateCreatureInputDefaultFormName');
    }

    triggerValidationError() {
      this.getDefaultId().clear();
    }

    createCreature() {
      cy.get('#CallOperationActionActionGroupTestGodActionGroupTestViewStarPlanetsViewActionGroupTestGodActionGroupTestViewPlanetCreateCreatureButtonCallOperation-action-form-action-submit').click();
    }

    createCreatures(creatureProps) {
      cy.get('#ButtonActionGroupTestGodActionGroupTestViewStarPlanetsViewDefaultViewGroupActionGroupCreateCreature').click();
      if(creatureProps.name != null){
        cy.get('#TextInputActionGroupTestGodActionGroupTestViewPlanetCreateCreatureInputDefaultFormName').clear().type(creatureProps.name);
      }

      if(creatureProps.id != null){
        cy.get('#NumericInputActionGroupTestGodActionGroupTestViewPlanetCreateCreatureInputDefaultFormId').type('{selectall}').type(creatureProps.id);
      }
//      cy.get('#CallOperationActionActionGroupTestGodActionGroupTestViewStarPlanetsViewActionGroupTestGodActionGroupTestViewPlanetCreateCreatureButtonCallOperation-action-form-action-submit').click();
//      cy.get('#ButtonActionGroupTestGodActionGroupTestViewStarPlanetsViewDefaultViewGroupActionGroupCreateCreature').click();
//      cy.get('#TextInputActionGroupTestGodActionGroupTestViewPlanetCreateCreatureInputDefaultFormName').clear().type('Creature2');
      cy.get('#CallOperationActionActionGroupTestGodActionGroupTestViewStarPlanetsViewActionGroupTestGodActionGroupTestViewPlanetCreateCreatureButtonCallOperation-action-form-action-submit').click();
    }

    getRowsOfCreatures() {
      return cy.get('#TableActionGroupTestGodActionGroupTestViewStarPlanetsViewDefaultViewGroup2RightCreaturesLabelWrapperCreatures .MuiDataGrid-virtualScrollerRenderZone > .MuiDataGrid-row');
    }

    sortByName() {
      cy.get('.MuiButtonBase-root.MuiIconButton-root.MuiIconButton-sizeSmall.css-lawd66:nth(0)').click();
    }
}
