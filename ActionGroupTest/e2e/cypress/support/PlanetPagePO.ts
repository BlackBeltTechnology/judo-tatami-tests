import { Creature } from "./Interfaces";

export class PlanetPagePO {
  creatures = new Creatures();

  getRows() {
    return cy.get(
      '#TableActionGroupTestGodActionGroupTestViewGalaxyStarsViewDefaultViewPlanetsLabelWrapperPlanets .data-grid-row',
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
    if (creatureProps.name !== '' && creatureProps.name) {
      cy.get('#TextInputActionGroupTestGodActionGroupTestViewPlanetCreateCreatureInputDefaultFormName')
        .clear()
        .type(creatureProps.name);
    }

    if (creatureProps.id !== undefined) {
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
      '#TableActionGroupTestGodActionGroupTestViewStarPlanetsViewDefaultViewGroup2RightCreaturesLabelWrapperCreatures .data-grid-row',
    );
  }

  sortByName() {
    cy.get('#TableActionGroupTestGodActionGroupTestViewStarPlanetsViewDefaultViewGroup2RightCreaturesLabelWrapperCreatures div.data-grid-column-header[data-field="name"]').click();
  }

  setRowPerPage(value: number) {
    cy.get('#\\:r2j\\:').click();
    cy.get(`ul > li[data-value="${value}"]`).click();
  }

  pageBackward() {
    cy.get('button > svg[data-testid="KeyboardArrowLeftIcon"]').click();
  }

  pageForward() {
    cy.get('button > svg[data-testid="KeyboardArrowRightIcon"]').click();
  }
}
