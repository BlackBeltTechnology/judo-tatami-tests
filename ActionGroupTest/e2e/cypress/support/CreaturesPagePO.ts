export class CreaturePagePO {
  getRows() {
    return cy.get(
      '#PageDefinitionActionGroupTestGodActionGroupTestGodCreaturesTable-data-grid .data-grid-row',
    );
  }

  clickOnPlanet() {
    cy.get(
      '#NavigationToPageActionActionGroupTestGodActionGroupTestGodCreaturesViewActionGroupTestGodActionGroupTestViewCreaturePlanetButtonNavigate',
    ).click();
  }
}
