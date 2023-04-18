import { Creature } from "./Interfaces";

export class PlanetPagePO {
  creatures = new Creatures();

  getRows() {
    return cy.get(
      '#TableActionGroupTestGodActionGroupTestViewGalaxyStarsViewDefaultViewPlanetsLabelWrapperPlanets .MuiDataGrid-virtualScrollerRenderZone > .MuiDataGrid-row',
    );
  }

  clickOnCreateLife() {
    cy.get(
      '#CallOperationActionActionGroupTestGodActionGroupTestViewStarPlanetsViewActionGroupTestGodActionGroupTestViewPlanetCreateLifeButtonCallOperation',
    ).click();
  }

  clickOnDestroyLife() {
    cy.get('#ButtonActionGroupTestGodActionGroupTestViewStarPlanetsViewDefaultViewGroupActionGroupDestroyLife').click();
  }

  getHabitable() {
    return cy.get('#SwitchActionGroupTestGodActionGroupTestViewStarPlanetsViewDefaultViewGroup2LeftHabitable');
  }

  getInhabited() {
    return cy.get('#SwitchActionGroupTestGodActionGroupTestViewStarPlanetsViewDefaultViewGroup2LeftInhabited');
  }

  getPeaceful() {
    return cy.get('#SwitchActionGroupTestGodActionGroupTestViewStarPlanetsViewDefaultViewGroup2LeftPeaceful');
  }
}

export class Creatures {
  clickOnCreateCreatures() {
    cy.get(
      '#ButtonActionGroupTestGodActionGroupTestViewStarPlanetsViewDefaultViewGroupActionGroupCreateCreature',
    ).click();
  }

  cancelCreateCreatureModal() {
    cy.get(
      '#CallOperationActionActionGroupTestGodActionGroupTestViewStarPlanetsViewActionGroupTestGodActionGroupTestViewPlanetCreateCreatureButtonCallOperation-action-form-action-cancel',
    ).click();
  }

  getDefaultId() {
    return cy.get('#NumericInputActionGroupTestGodActionGroupTestViewPlanetCreateCreatureInputDefaultFormId');
  }

  getDefaultName() {
    return cy.get('#TextInputActionGroupTestGodActionGroupTestViewPlanetCreateCreatureInputDefaultFormName');
  }

  createCreature(creatureProps: Creature) {
    cy.get(
      '#ButtonActionGroupTestGodActionGroupTestViewStarPlanetsViewDefaultViewGroupActionGroupCreateCreature',
    ).click();
    if (creatureProps.name != '' && creatureProps.name != undefined) {
      cy.get('#TextInputActionGroupTestGodActionGroupTestViewPlanetCreateCreatureInputDefaultFormName')
        .clear()
        .type(creatureProps.name);
    }

    if (creatureProps.id != undefined) {
      cy.get('#NumericInputActionGroupTestGodActionGroupTestViewPlanetCreateCreatureInputDefaultFormId')
        .type('{selectall}')
        .type(creatureProps.id.toString());
    }

    cy.get(
      '#CallOperationActionActionGroupTestGodActionGroupTestViewStarPlanetsViewActionGroupTestGodActionGroupTestViewPlanetCreateCreatureButtonCallOperation-action-form-action-submit',
    ).click();
  }

  getRowsOfCreatures() {
    return cy.get(
      '#TableActionGroupTestGodActionGroupTestViewStarPlanetsViewDefaultViewGroup2RightCreaturesLabelWrapperCreatures .MuiDataGrid-virtualScrollerRenderZone > .MuiDataGrid-row',
    );
  }

  sortByName() {
    cy.get('.MuiButtonBase-root.MuiIconButton-root.MuiIconButton-sizeSmall.css-lawd66:nth(0)').click();
  }

  setRowPerPage(value: number) {
    cy.get('#\\:r2j\\:').click();
    cy.get(`li.css-kl6k1z[data-value="${value}"]`).click();
  }

  pageBackward() {
    cy.get('.css-junwmw:nth(0)').click();
  }

  pageForward() {
    cy.get('.css-junwmw:nth(1)').click();
  }
}
