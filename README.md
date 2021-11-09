# Judo Tatami Tests

Small (or not too big) test models created for frontend (and sometimes backend) testing.

## How to Use?
To generate artifacts, run model transformation pipeline and create and package flutter applications, run `mvn clean install`

Submodules include `model` and `frontend` and can be run separately. Submodule `frontend` includes each actor of the application as submodules, which can also be compiled separately.

### Actor Submodules
The following profile options can be used as system parameter to setup the build:

- `skipDist`: Use this profile option to skip web build for the project. When the application is run by Android Studio or other IDE, this is not necessary.

- `forceClean`: Without this profile option, the `build_runner` will make and incremental build, meaning that the cached states are reused. Try this option first, if there are any build problems.

- `runServer`: Full compile is not necessary every time when there is a frontend model change, e.g. placement, change in component order. In a separate terminal window run `mvn install -DskipDist -DrunServer`. Go to `http://localhost:5555`. The normal build (with `-DskipDist`) then can be run, and following a page refresh, the new version will be available.

## Test Models
### CreatePagesTest
This model was created to test in memory SET, ADD and REMOVE actions on CREATE pages. The related issue is [JNG-2571](https://blackbelt.atlassian.net/browse/JNG-2571).
Run the application. Navigate to the VIEW page of a "Professional" and on the "Skills" table chose the CREATE action.
On the CREATE page of the new "Skill" you should be able to select and add "Projects" to the "Projects" table.
 
### OptionalTypeTest
This test model was created to reproduce the bug [JNG-2975](https://blackbelt.atlassian.net/browse/JNG-2975).

Run the application and select the 'Companies' menu item, the select a 'Company'. On its view page there is a table of 'Bank Accounts'. Order the table by 'balance' which is a derived attribute, and check if the paging keeps the order.
For backend testing a postman collection is included in the folder `postman`.

###  TemplateRefactorTest
This test model was created to test the refactored folder structure of generated clients.
Related issues include [JNG-2713](https://blackbelt.atlassian.net/browse/JNG-2713) and [JNG-2694](https://blackbelt.atlassian.net/browse/JNG-2694)
Run the application and check the folder structure of the application.

### SetActionTest
This test model was created to reproduce the bug [JNG-2419](https://blackbelt.atlassian.net/browse/JNG-2419)

### FormsTest
Test model was created to test custom onBlur handler, the related issue is [JNG-3043](https://blackbelt.atlassian.net/browse/JNG-3043). 

### ActionGroupTest
This test model was created to test the new button widget that groups certain actions as described in the issue [JNG-2594](https://blackbelt.atlassian.net/browse/JNG-2594).

### CRUDActionsTest
This test model was created to test all kinds of CRUD actions.
All actors have two menu items, "Single" and "Many". "Single" items have single relations, "Many" items have many relations.
All CRUD flags are enabled, so all possible operations are generated.

### OperationWithInputAndOutputTest


### TransientRangeTest
This test model was created to test whether ~range operation is generated for a transient relation.
Run the application, select the only menu item available, select one 'Window' from the list, and call the operation Decorate.
The operation has an input parameter, which has a transient relation 'fruits'. If you can select fruits on the input page, ~range operation was created.

### ContainerExpressionTest
This test model was created to reproduce bug [JNG-2978](https://blackbelt.atlassian.net/browse/JNG-2978).

### TransientFieldsTest
This test model was created to test the appearance and behaviour of all kinds of transient fields.
The test model includes transient relations and attributes, together with unmapped transfer objects as input and output parameters.
Related issues include [JNG-2895](https://blackbelt.atlassian.net/browse/JNG-2895) and [JNG-2329](https://blackbelt.atlassian.net/browse/JNG-2329)
Run the application, select 'Campaigns' menu item. Create a new 'Campaign', then check the view page of your newly created campaign.
Try to call the operations 'Submit Request' (unmapped input) and 'Calculate Message' (unmapped output).

### UpdateOutputTest
This test model was created to test the changes related to [JNG-3169](https://blackbelt.atlassian.net/browse/JNG-3169).
It can also be used to test [JNG-2329](https://blackbelt.atlassian.net/browse/JNG-2329).
Run the application. There are three menu items, each represent a behaviour (update, delete, readOnly).
Go through each menu items, and test the possible actions.

### ReadOnlyTest
This test model was created to test the appearance and behaviour of read only and disabled fields.
The test model includes text, numeric, date, datetime input fields and link components along with switches that can make fields enabled and disbaled.
Related issues include [JNG-3144](https://blackbelt.atlassian.net/browse/JNG-3144) and [JNG-3145](https://blackbelt.atlassian.net/browse/JNG-3145)
Run the application, select 'Doors' menu item. Create a new 'Door', check how the combobox on the create page behaves.
Then select the 'Rooms' menu item and create a new 'Room'. Check the view page of your newly created 'Door'. On the view page create furnitures and colours, and check test their create pages as well.
Go to the edit page of the 'Room' and test enabled and disabled behaviour and look with the switches.

### CardsAndLabelsTest
The purpose of this test model is to test design features, especially card groups and group labels.
The related issue is [JNG-2668](https://blackbelt.atlassian.net/browse/JNG-2668)

### UpdateActionTest
This test model was created to reproduce the bug [JNG-3032](https://blackbelt.atlassian.net/browse/JNG-3032)
Frontend was automatically generated and not relevant for frontend testing.
For backend testing a postman collection is included in the folder `postman`.

### OperationParametersTest
This test model was created to test operation input and output pages. This test model includes operations with mapped and unmapped inputs and outputs, along with mandatory and conditional confirmations.
It also includes an operation that has both input and output.
Run the application. Select "Gardeners" menu item to test operation inputs. Select a "Gardener" and try all operations on its VIEW page. These operations create "Garden" objects. The menu item "Gardens" is created to review the "Garden" objects created by the mentioned operations.
There is also an operation here that has both input and output.
Select "Florists" menu item to test operation outputs. Select a "Florist" andn try all operations on its VIEW page.

### AttributeNameTest
The purpose of this test model was to recreate the bug [JNG-2568](https://blackbelt.atlassian.net/browse/JNG-2568).

### BinaryTypeTest
This test model was created to test upload and download buttons that represent binary type inputs. It was also used for testing Designer features that allow creating Binary Types and Mime Types.
The related issues are [JNG-2476](https://blackbelt.atlassian.net/browse/JNG-2476) and [JNG-3194](https://blackbelt.atlassian.net/browse/JNG-3194).
