# Feature: Multi-Actor Applications

## Overview

Multi-actor applications support multiple user roles (actors) within a single application, each with their own set of accessible pages and operations. Actors can share authentication realms or use separate ones, and the application selection screen allows users to choose which role to enter when they have access to multiple.

## Behaviors

### Application Selection

- When a user's authentication token is recognized by multiple actors (roles), the application presents an **application selector screen**.
- The selector lists all available actors/roles for the authenticated user.
- The user chooses which actor to enter, and the application loads that actor's menu and pages.

### Actor Isolation

- Each actor sees only its own access points (menu items, pages, operations).
- Different actors can expose different views of the same underlying entity through different transfer objects.
- An actor's menu items are determined by its `access` declarations in the ESM model.

### Realm Configuration

Realms determine how authentication is partitioned:

| Realm | Actors Using It | Behavior |
|---|---|---|
| `DEFAULT` | ActorAnon1, ActorAnon2 | Anonymous actors in the default realm — no login required |
| `COOL_STORY` | ActorWithRealm, ActorWithSameRealm | Two actors sharing one Keycloak realm — triggers disambiguation |
| `OTHER_STORY` | ActorWithOtherRealm | Separate Keycloak realm — independent authentication |

### Shared Realm Disambiguation

- When two actors share the same realm (e.g., `COOL_STORY`), a user authenticated in that realm may have access to both actors.
- The application selector must allow the user to choose between them.
- This is the primary scenario this model tests.

### Actor Types

All actors in the test model are:
- **Type**: `HUMAN` (interactive user interface)
- **Anonymous**: `true` (token/claim-based identity, not username/password login form)
- **Principal**: Some actors have a `principal` transfer object that maps to the `User` entity via claims (e.g., `EMAIL` claim).

### Tested Actor Configuration

| Actor | Realm | Principal | Claims | View |
|---|---|---|---|---|
| `ActorAnon1` | DEFAULT | none | none | `UserForAnon1` (email, name) |
| `ActorAnon2` | DEFAULT | none | none | `UserForAnon2` (email, name) |
| `ActorWithRealm` | COOL_STORY | `UserForActorWithRealm` | EMAIL | `UserForActorWithRealm` (email, name) |
| `ActorWithSameRealm` | COOL_STORY | `UserForActorWithSameRealm` | EMAIL | `UserForActorWithSameRealm` (email, name) |
| `ActorWithOtherRealm` | OTHER_STORY | `UserForActorWithOtherRealm` | EMAIL | `UserForActorWithOtherRealm` (email, name) |

### Data Model

- A single `User` entity with `name` (String) and `email` (Email) fields.
- Five different transfer objects (`UserForAnon1`, `UserForAnon2`, etc.) all map to the same `User` entity but are exposed through different actors.
- Seed data creates three users: `user1@test.hu`, `user2@test.hu`, `user3@test.hu`.

### UI Per Actor

Each actor exposes one menu item pointing to a table/form/view of their corresponding transfer object. The views show two fields: `email` and `name`. The UI is deliberately minimal — the routing and selection between actors is the tested feature, not the content.

## Relation to Domain Model

- **ESM Actor**: Defined with `type: HUMAN`, `realm`, optional `principal` reference, and `access` declarations.
- **Realm**: A string identifier that maps to a Keycloak realm for authentication.
- **Principal**: A transfer object that represents the authenticated user. The `claim` attribute (e.g., EMAIL) determines how the user is identified from the authentication token.
- **Access**: Each actor's `access` declarations determine which transfer objects appear as menu items.

## Test Coverage

| Test File | Model | Tests | What's Verified |
|---|---|---|---|
| *No E2E tests* | ApplicationSelectionTest | 0 | **Model-only** — no Playwright tests exist for this model |

## Gaps & Notes

- **No E2E tests**: This model has no `playwrightTest: true` in test-models.yaml and no Playwright test suite. The multi-actor behavior is defined only in the ESM model.
- **Key untested scenario**: The application selector screen (choosing between ActorWithRealm and ActorWithSameRealm when authenticated in COOL_STORY realm) is not verified by any automated test.
- **Keycloak dependency**: Testing multi-actor apps requires a running Keycloak instance with configured realms, making E2E testing more complex than single-actor models.
- **Potential E2E coverage**: Tests could verify:
  - Application selector appears for shared-realm actors
  - Selecting an actor loads the correct menu and pages
  - Switching between actors shows different data views
  - Anonymous actors bypass the selector
