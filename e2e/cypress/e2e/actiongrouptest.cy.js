describe('actiongrouptest', () => {
  it('dashboard contents are ok', () => {
    cy.visit('/')

    cy.get('.MuiTypography-h5').should("have.text", "GodDashboard")
    cy.get('.MuiPaper-rounded').should("have.text", "Page contents go here")
  })

  it('navigate to galaxies table', () => {
    cy.visit('/')

    cy.get('.MuiList-root .MuiListItemButton-root:nth-child(1)').click()

    cy.url().should('include', '/god/galaxies/table')
  })
})