# TestOptionalType

This test model was created to reproduce the bug [JNG-2975](https://blackbelt.atlassian.net/browse/JNG-2975).

## How to use?
Run the application and select the 'Companies' menu item, the select a 'Company'. On its view page there is a table of 'Bank Accounts'. Order the table by 'balance' which is a derived attribute, and check if the paging keeps the order.
For backend testing a postman collection is included in the folder `postman`.

