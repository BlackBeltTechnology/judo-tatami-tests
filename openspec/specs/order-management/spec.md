# Feature: Order Management

## Overview

The SimpleOrderManagement model is a realistic e-commerce order management application that showcases a complete domain with customer authentication, self-registration, order creation with line items, address management, and a dashboard-centric UX. It demonstrates a multi-role application with a principal-based authenticated actor and a separate anonymous registration flow.

## Behaviors

### Registration Flow (Anonymous Actor)

- **Registration page**: An anonymous landing page with a "Welcome" framed group and a "Registration" button.
- **Registration form**: Opens a `NewUser` form with fields:
  - `name` (String)
  - `email` (Email)
  - `gender` (Enum: MALE, FEMALE) rendered as a COMBO dropdown
  - `dateOfBirth` (Date)
  - Address fields: `city`, `postalCode`, `addressLine1`, `country` (selector from Country entities)
- **Submit**: Creates a new user account with the provided information.
- **Self-service**: No admin approval needed — the user is created immediately.

### Customer Dashboard (Authenticated Actor)

- **Authentication**: The Customer actor uses Keycloak realm `SIMPLEORDER` with EMAIL claim to identify the user.
- **Home dashboard**: A single-entity view (0..1 access, derived by matching the actor's email) showing:
  - **Personal group** (framed): `name`, `gender` (read), `dateOfBirth` (read)
  - **Address group** (framed table): List of customer addresses with columns `city`, `postalCode`, `addressLine1`, `country`
  - **Action group** (framed): "Create New Order" button with basket icon

### Order Creation

- **Operation**: `createNewOrder` operation on the Home dashboard.
- **Input form** (`CreateOrderDTO`): Transient DTO with:
  - `shippingAddress` selector (from customer's saved addresses)
  - `billingAddress` selector (from customer's saved addresses)
- **Submit**: Creates a new order linked to the authenticated customer.

### Order Viewing

- **My Orders access**: Table view showing all customer orders.
- **Columns**: `orderNumber` (Integer), `orderDate` (Date).
- **Order detail view** (`OrderDTO`):
  - **Header group** (framed): `orderNumber`, `orderDate`
  - **Shipping Address table** (truck icon): address details
  - **Billing Address table** (receipt icon): address details
  - **Items group** (framed table): order line items with `product` (String), `quantity` (Integer), `price` (Double)

### Seed Data

The custom Java init operation creates:
- **3 Countries**: Hungary (HU), United Kingdom (UK), Slovakia (SK)
- **2 Users**:
  - `test1@bb.hu` (Male, "Test User 1") with Budapest address (Ganz utca 16, 1027)
  - `test2@bb.hu` (Female, "Test User 2") with Budapest address (Bem utca 1, 1115)
- **13 Orders for user1**:
  - Order 1: items "Prod 1" (qty 12, $13), "Prod 2" (qty 44, $30), "Prod 3" (qty 3, $45)
  - Order 2: items "Shifter" (qty 12, $13), "Lifter" (qty 44, $330), "Puffer" (qty 3, $444)
  - Orders 3–13: empty orders (for pagination testing)

### Custom Java Implementation

Unlike most models that use pure ESM expressions, SimpleOrderManagement has a custom Java `InitCustomImplementation`:
- Located at `application/app/src/main/java/.../InitCustomImplementation.java`
- Uses OSGi `@Component` annotation for service registration
- Uses the JUDO SDK DAO API to create entities programmatically
- Listed in `.generator-ignore` to survive code regeneration

### Actor Structure

| Actor | Realm | Authentication | Menu Items |
|---|---|---|---|
| Customer | SIMPLEORDER | Keycloak (EMAIL claim) | Home (dashboard), My Orders (table) |
| Registration | DEFAULT | Anonymous | Registration (form) |

### Domain Entity Relationships

```
User (name, email, gender, dateOfBirth)
├── addresses [0..*] ──composition──> Address (addressLine1, city, postalCode)
│                                      └── country ──association──> Country (name, code)
└── orders [0..*] ──(implicit via Customer)──> Order (orderNumber, orderDate)
                                                ├── shippingAddress ──composition──> Address
                                                ├── billingAddress ──composition──> Address
                                                └── items [0..*] ──composition──> OrderItem (product, quantity, price)
```

## Relation to Domain Model

- **ESM Actor with Principal**: The Customer actor has a `principal` transfer object (`CustomerPrincipal`) that maps to the `User` entity. The `claim: EMAIL` attribute binds the authenticated user's email to the entity lookup.
- **Dashboard Access (0..1)**: The Home dashboard is a `0..1` access with a derived expression that filters users by the actor's email. This produces a single-entity view rather than a table.
- **Collection Access (0..*)**: My Orders is a `0..*` access with a derived expression that filters orders belonging to the authenticated customer.
- **Custom Implementation**: The `Init` operation has `customImplementation: true`, requiring a hand-written Java class in the `app/` module.
- **OperationForm**: The "Create New Order" and "Registration" buttons use the `OperationForm` UI pattern — a button that opens a transient input form.

## Test Coverage

| Test File | Model | Tests | What's Verified |
|---|---|---|---|
| *No E2E tests* | SimpleOrderManagement | 0 | **Model-only** — no Playwright tests exist for this model |

## Gaps & Notes

- **No E2E tests**: This model has no `playwrightTest: true` in test-models.yaml and no Playwright test suite. It has a generated frontend application but no automated verification.
- **Custom Java**: This is the only model with a custom Java `Init` implementation. Other models use pure ESM expression bodies for their init operations.
- **Rich domain**: This model has the most realistic business domain of all test models, making it ideal for showcasing JUDO's capabilities to stakeholders.
- **Potential E2E coverage**: Tests could verify:
  - Registration flow (form fill → submit → user created)
  - Customer login and dashboard rendering
  - Address list on dashboard
  - Create new order (select addresses → submit → order appears in list)
  - Order detail view with line items
  - Pagination on My Orders (13 orders)
  - Principal-based data isolation (user1 sees only their orders)
