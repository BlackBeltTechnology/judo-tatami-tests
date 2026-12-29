### Stars Aggregation Composition Table on Galaxies Access View Page (Create, Update, Delete)
* Aggregation Table {C,U,D}
* Aggregation Compositon Table missing required elements
* Paging Aggregation Table
* Sorting on Aggregation Table
### Operation Input Modal
* Test operation faults
### The Galaxies Access Table Page loads, filters, and sorts data
* Loads data on Access Table
* String filters (eq, neq, like, matches) on Galaxies Access Table Page
* Number filters (eq, lt, gt, le, ge) on Galaxies Access Table Page
* Sort on Galaxies Access Table Page
### Galaxies Access Create Modal
* Missing mandatory fields trigger validation error on Galaxies Create Form
* Primitive types can be filled out on Galaxies Create Form and created view page has the previously filled data
* Test name of Galaxy is unique
* Default values are filled correctly on Creatures (rewarded, punished)
### Test Single Association View Page
* Can navigate from creature view page to planet view page
* Single Association Association Table Actions
### Test the space probe entity on Frontend
* Space Probe Access Table {C, U, D}
### Test the Star Systems Access View Page
* Test Stars Composition Association Table {C,D}
### Single Aggregation Relation View Page
* Editing primitive values update the values on the screen after saving them
* Validate Single Association Aggregation (missing attributes)
### Test the requiredBy, enabledBy features
* Space Ship (RequiredBy field and relation) on Form Page
* Space Ship (RequiredBy field and relation) on View Page
* Space Ship (Read-only relations (relations and relation-actions are disabled))
* The table action are not available when the view is in edit mode (association aggregations) (skipped)
### Test List Association Relation Table Page
* Open matters view and loads data
* Test sort matters
* Filter matters
* Add and clear works on matters
* Paging and count rows on matters (Association Association Table)
* Enum autocompletion test (Matters on Form and View page)
### Test the BULK operations on Stars
* Table BULK Operation (startWar, endWar) (Composition Aggregation)
### Galaxies Access View Page
* Primitive types are present, values are fine on Access View page
* Relation types are present on Access View page
* Edit primitives in Access View page
* Derived primitives cannot be set
* Removing required primitive value in edit mode triggers validation error when submitting the form
* Removing required primitive value in edit mode not cause validation error in nested validation
* The table action are not available when the view is in edit mode (composition aggregations) (skipped)
### Test the main functions on ActionGroupTest
* Filter the created TestGalaxy (Access Table page : Filter)
* Check the created TestGalaxy attributes and relations (Access View page)
* Modify the created TestGalaxy (Access View page : Update)
* Astronomer (Single Aggregation Association actions on Access View page)
* Astronomer overwrite create (Single Aggregation Association on Access View page)
* Create Matter operations (Operation with unmapped transfer object input)
* Create Star, create Planet (Collection Aggregation Composition)
### Test the operations on Planet
* Operation without input and output (createLife, destroyLife, startWar, endWar)
* Operation with mapped input (punishCreature, rewardCreature (required input 1..1), sendASign (optional input 0..1))
* Operation with mapped output (chooseTheMessiah (optional 0..1))
* Creatures operations (mapped input 1..1)
### Test the row operations on Planet
* Row operation with mapped output in View Page (hateGod, loveGod 1..1)
* Row operation with mapped input in View Page (talkToGod 1..1)
* Row operation with mapped output Table Page (hateGod, loveGod 1..1))
* Row operation with mapped input in Table Page (talkToGod 1..1)
### Operation Create Input Modal (Transient Input)
* Default values coming from backend are filled in
* Missing required attributes trigger validation errors
* Sings table add, remove, bulk operations (add, remove) (Transient add, remove)
* After the create operation, the created item appeared
### Test CRUD actions on single and many relations
* Test Many Association/Association (TransferB)
* Test Many Aggregation/Association (TransferC) (skipped)
* Test Many Aggregation/Composition (TransferE)
* Test Many Association/Composition (TransferD)
* Test Many Association/Association inline (TransferF)
* Check values of Single Relations
* Test Single Aggregation/Association
* Test Single Aggregation/Composition
### Test the collection relations as tag component
* Test Collection Aggregation Composition Tag componenet (create, remove, removeAll) in Form Page (TransferE)
* Test Collection Aggregation Association Tag componenet (add, remove, removeAll) (TransferC)
* Test Collection Transient Tag componenet (add, remove, removeAll) (TransferE) on Form
* Test Collection Aggregation Composition Tag componenet (create, remove, removeAll) (TransferE) in Page (skipped)
* Test Collection Aggregation Association Tag componenet (create, remove, removeAll) (TransferC) in Page
* Test Collection Transient Tag componenet (add, remove, removeAll) (TransferE) on View Page
* Test Collection Association Composition Tag componenet (create, remove, removeAll) (TransferE) in Page
* Test Collection Association Association Tag componenet (create, remove, removeAll) (TransferB) in View Page
### Test selected range items are not selectable in the selector dialog.
* Check selected relation element is disabled in the selector list (Single Association Aggregation)
* Check no selector list for Single Composition Aggregation
* Check selected relation element is disabled in the selector list (Single Association Association Inline)
* Check no selector list for Inline Single Composition Association
* Check selected relation element is disabled in the selector list (Collection Association Association)
* Check no selector list for Many Composition Association
* Check selected relation element is disabled in the selector list (Collection Association Aggregation)
* Check selected relation element is disabled in the selector list (Collection Association Association Inline)
* Check no selector list for Many Composition Aggregation
### Test the inline edit feature in aggregation table component
* Default values are presented in inline create on Form Page (Aggregation Association)
* Default values are presented in inline create on Form Page (Aggregation Composition)
* Modify and save an inline element on Form (Aggregation Compostion) (skipped)
* Modify and save an inline element on Form (Aggregation Association) (skipped)
* Default values are represented in inline create on View Page (Aggregation Composition)
* Default values are represented in inline create on View Page (Aggregation Association)
* Inline create validate the values on View Page (Aggregation Composition)
* Inline create validate the values on View Page (Aggregation Associaiton)
* Change values in inline edit on View Page (Aggregation Composition)
* Change values in inline edit on View Page (Aggregation Association)
* Aggregation Composition multi line edit in View Page
* Multi line edit on View Page
### Test the single association table component
* Test Single Optional Association/Association Table Component (TransferB)
* Test Single Required Association/Association Table Component (TransferB)
* Test Single Required Association/Association Table Component (TransferB) Form throw error if not set
* Test Single Derived Association/Association Table Component (TransferB) (skipped)
* Test Single Optional Compostition/Association Table Component (TransferD)
* Test Single Derived Compostition/Association Table Component (TransferD) (skipped)
* Test Single Required Association/Association create overwrite in Table Component (TransferB)
### Test CRUD actions on many relations
* Create an instance (BoxManyRelations)
* Check values of derived association and test update (BigThings)
* Check values of derived association aggregation and test update and delete (SmallItems) (skipped)
* Test Create, Update, Delete on Composition/Association (Things)
* Test Create, Update, Delete on Composition/Aggregation (Items)
* Test Create, Update, Delete, Add, Remove on Association/Aggregation (RecycledItems)
* Test Create, Update, Delete, Add, Remove on Association/Association (RecycledThings)
* Test Create, Update, Delete, Add, Remove on Association/Association (CreateSmallItems)
* Delete created item
### Test CRUD actions on single relations
* Check values
* Test Update on Derived Derived/Aggregation (RedLid)
* Test Update on Derived Derived/Association (RedLining)
* Test Update on Derived Composition/Aggregation (Lining)
* Test Update on Derived Association/Aggregation (Lid)
### Test Florists row operations
* Create Bouquet Plan row operation (output type is unmapped transfer object 0..1)
* Create Bouquet row operation (output type is entity type 0..1)
* Decorate Garden row operation (output type is mapped transfer object 0..1)
### Test Gardeners operations
* Create Garden operation (unmapped to input 0..1)
* Mown the Lawn operation (entity type input 0..1)
* Grow Flowers operation (mapped to input 0..1) Conditional dialog (Condition false)
* Grow Flowers operation (mapped to input 0..1) Conditional dialog (Condition true)
* Pick Some Flowers operation (operation with mapped to as input and entity as output)
### Test Florists operations
* Create Bouquet Plan operation (output type is unmapped transfer object 0..1)
* Create Bouquet operation (output type is entity type 0..1)
* Decorate Garden operation (output type is mapped transfer object 0..1)
### Test Gardeners row operations
* Create Garden row operation (unmapped to input 0..1)
* Mown the Lawn row operation (entity type input 0..1)
* Grow Flowers row operation (mapped to input 0..1) Conditional dialog (Condition false)
* Grow Flowers row operation (mapped to input 0..1) Conditional dialog (Condition true)
* Pick Some Flowers row operation (operation with mapped to as input and entity as output)
### Test CRUD on recursive Aggregation
* Test Create, Update, Delete on recursive derived aggregation relations
## Architecture

One Karaf assembly contains one frontend per actor, selected by the Maven property
`frontendType` (`react` by default). The tests target it through one `PLAYWRIGHT_BASE_URL`.
The checked-in `tests/**/*.spec.ts` files use the canonical `@judo/test-ids` grammar; no
alternate frontend-specific spec tree or engine conditional is generated.

CI tests the React build. The `Playwright E2E Tests` workflow is meant for a deployment of the
CI-built React image: its job and report names say React as fixed text, and it does not check
which frontend is deployed. CI does not test the runtime. Testing the runtime needs a separate
runtime build: build the models and the distribution with `-DfrontendType=runtime`, start that
Karaf, and run the same tests against it.

The workflow has one serialized execution per test actor. It runs with retries disabled,
resets the selected deployment's dataset before mutating tests, and publishes the HTML report
and retained failure traces.

A selector failure is classified as a runtime contract gap, runtime behavior defect, test
assumption defect, or environment failure. Repair the owning layer and rerun the unchanged
scenario; never add label/glyph/positional fallbacks, dual-shape selectors, or permanent
divergence skips.
