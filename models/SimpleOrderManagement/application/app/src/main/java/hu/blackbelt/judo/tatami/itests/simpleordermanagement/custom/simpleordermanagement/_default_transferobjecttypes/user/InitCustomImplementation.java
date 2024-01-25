//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #allCustomizableOperations(#model)
// Path expression: '/'+#emptyCustomOperationOsgiParentPath(#self)+'/'+#emptyCustomOperationOsgiName(#self)+'.java.default'
// Template name: empty-custom-operation-implementation-osgi.java
// Template file: osgi/empty-custom-operation-implementation-osgi.java.hbs
// Debug: false
// Payload validator: false
// Optional types: false

package hu.blackbelt.judo.tatami.itests.simpleordermanagement.custom.simpleordermanagement._default_transferobjecttypes.user;

import hu.blackbelt.judo.tatami.itests.simpleordermanagement.api.simpleordermanagement._default_transferobjecttypes.address.Address;
import hu.blackbelt.judo.tatami.itests.simpleordermanagement.api.simpleordermanagement._default_transferobjecttypes.address.AddressDao;
import hu.blackbelt.judo.tatami.itests.simpleordermanagement.api.simpleordermanagement._default_transferobjecttypes.address.AddressForCreate;
import hu.blackbelt.judo.tatami.itests.simpleordermanagement.api.simpleordermanagement._default_transferobjecttypes.country.Country;
import hu.blackbelt.judo.tatami.itests.simpleordermanagement.api.simpleordermanagement._default_transferobjecttypes.country.CountryDao;
import hu.blackbelt.judo.tatami.itests.simpleordermanagement.api.simpleordermanagement._default_transferobjecttypes.country.CountryForCreate;
import hu.blackbelt.judo.tatami.itests.simpleordermanagement.api.simpleordermanagement._default_transferobjecttypes.order.Order;
import hu.blackbelt.judo.tatami.itests.simpleordermanagement.api.simpleordermanagement._default_transferobjecttypes.order.OrderDao;
import hu.blackbelt.judo.tatami.itests.simpleordermanagement.api.simpleordermanagement._default_transferobjecttypes.order.OrderForCreate;
import hu.blackbelt.judo.tatami.itests.simpleordermanagement.api.simpleordermanagement._default_transferobjecttypes.orderitem.OrderItemForCreate;
import hu.blackbelt.judo.tatami.itests.simpleordermanagement.api.simpleordermanagement._default_transferobjecttypes.user.User;
import hu.blackbelt.judo.tatami.itests.simpleordermanagement.api.simpleordermanagement._default_transferobjecttypes.user.UserDao;
import hu.blackbelt.judo.tatami.itests.simpleordermanagement.api.simpleordermanagement._default_transferobjecttypes.user.UserForCreate;
import hu.blackbelt.judo.tatami.itests.simpleordermanagement.api.simpleordermanagement.customerprincipal.CustomerPrincipal;
import hu.blackbelt.judo.tatami.itests.simpleordermanagement.api.simpleordermanagement.customerprincipal.CustomerPrincipalDao;
import hu.blackbelt.judo.tatami.itests.simpleordermanagement.api.simpleordermanagement.customerprincipal.CustomerPrincipalForCreate;
import hu.blackbelt.judo.tatami.itests.simpleordermanagement.api.simpleordermanagement.gender.Gender;
import org.osgi.service.component.annotations.Reference;

import java.time.LocalDate;
import java.util.List;


/**
 * 
 * 
 * var SimpleOrderManagement::Country hungary = new SimpleOrderManagement::Country(code = "HU", name = "Hungary");
 * new SimpleOrderManagement::Country(code = "UK", name = "United kingdom");
 * new SimpleOrderManagement::Country(code = "SK", name = "Slovakia");
 * 
 * // Important note: to create managed user in Keycloak the mapped pricnipal have to be used
 * // for creating user
 * var SimpleOrderManagement::User user1 = new SimpleOrderManagement::CustomerPrincipal(
 * 	email = 'test1@bb.hu',
 * 	name = "Test User 1",
 * 	gender = SimpleOrderManagement::Gender#MALE
 * )
 * 
 * user1.addresses += new SimpleOrderManagement::Address(
 * 	city = 'Budapest',
 * 	postalCode = '1027',
 * 	addressLine1 = 'Ganz utca 16.',
 * 	country = hungary
 * )
 * 
 * // Important note: to create managed user in Keycloak the mapped pricnipal have to be used
 * // for creating user	
 * var SimpleOrderManagement::User user2 = new SimpleOrderManagement::CustomerPrincipal(
 * 	email = 'test2@bb.hu',
 * 	name = "Test User 2",
 * 	gender = SimpleOrderManagement::Gender#MALE
 * )
 * 
 * user2.addresses += new SimpleOrderManagement::Address(
 * 	city = 'Budapest',
 * 	postalCode = '1115',
 * 	addressLine1 = 'Bem uta 1.',
 * 	country = hungary
 * )
 * 
 * 
 * var SimpleOrderManagement::Address address = new SimpleOrderManagement::Address(
 * 		city = 'Budapest',
 *     	postalCode = '1027',
 * 	    addressLine1 = 'Ganz utca 16.',
 * 	    country = hungary
 * );
 * address= mutable address;
 * 
 * var SimpleOrderManagement::Order order1 = new SimpleOrderManagement::Order(
 * 	orderNumber = 1,
 * 	orderDate = SimpleOrderManagement::types::Date!now(),
 * 	shippingAddress = address,
 * 	billingAddress = address,
 * 	customer = user1
 * )
 * order1.items += new SimpleOrderManagement::OrderItem(
 * 	product = "Prod 1",
 * 	quantity = 12.0,
 * 	price = 13
 * )
 * order1.items += new SimpleOrderManagement::OrderItem(
 * 	product = "Prod 2",
 * 	quantity = 44.0,
 * 	price = 30
 * )
 * order1.items += new SimpleOrderManagement::OrderItem(
 * 	product = "Prod 3",
 * 	quantity = 3.0,
 * 	price = 45
 * )
 * 
 * var SimpleOrderManagement::Order order2 = new SimpleOrderManagement::Order(
 * 	orderNumber = 2,
 * 	orderDate = SimpleOrderManagement::types::Date!now(),
 * 	shippingAddress = address,
 * 	billingAddress = address,
 * 	customer = user1
 * )
 * order2.items += new SimpleOrderManagement::OrderItem(
 * 	product = "Shifter",
 * 	quantity = 12.0,
 * 	price = 13
 * )
 * order2.items += new SimpleOrderManagement::OrderItem(
 * 	product = "Lifter",
 * 	quantity = 44.0,
 * 	price = 330
 * )
 * order2.items += new SimpleOrderManagement::OrderItem(
 * 	product = "Puffer",
 * 	quantity = 3.0,
 * 	price = 444
 * )
 * 
 * var SimpleOrderManagement::Order order3 = new SimpleOrderManagement::Order(
 * 	orderNumber = 3,
 * 	orderDate = SimpleOrderManagement::types::Date!now(),
 * 	shippingAddress = address,
 * 	billingAddress = address,
 * 	customer = user1
 * )
 * 
 * 
 * var SimpleOrderManagement::Order order4 = new SimpleOrderManagement::Order(
 * 	orderNumber = 4,
 * 	orderDate = SimpleOrderManagement::types::Date!now(),
 * 	shippingAddress = address,
 * 	billingAddress = address,
 * 	customer = user1
 * )
 * 
 * 
 * var SimpleOrderManagement::Order order5 = new SimpleOrderManagement::Order(
 * 	orderNumber = 5,
 * 	orderDate = SimpleOrderManagement::types::Date!now(),
 * 	shippingAddress = address,
 * 	billingAddress = address,
 * 	customer = user1
 * )
 * 
 * 
 * var SimpleOrderManagement::Order order6 = new SimpleOrderManagement::Order(
 * 	orderNumber = 6,
 * 	orderDate = SimpleOrderManagement::types::Date!now(),
 * 	shippingAddress = address,
 * 	billingAddress = address,
 * 	customer = user1
 * )
 * 
 * 
 * var SimpleOrderManagement::Order order7 = new SimpleOrderManagement::Order(
 * 	orderNumber = 7,
 * 	orderDate = SimpleOrderManagement::types::Date!now(),
 * 	shippingAddress = address,
 * 	billingAddress = address,
 * 	customer = user1
 * )
 * 
 * 
 * var SimpleOrderManagement::Order order8 = new SimpleOrderManagement::Order(
 * 	orderNumber = 8,
 * 	orderDate = SimpleOrderManagement::types::Date!now(),
 * 	shippingAddress = address,
 * 	billingAddress = address,
 * 	customer = user1
 * )
 * 
 * 
 * var SimpleOrderManagement::Order order9 = new SimpleOrderManagement::Order(
 * 	orderNumber = 9,
 * 	orderDate = SimpleOrderManagement::types::Date!now(),
 * 	shippingAddress = address,
 * 	billingAddress = address,
 * 	customer = user1
 * )
 * 
 * 
 * var SimpleOrderManagement::Order order10 = new SimpleOrderManagement::Order(
 * 	orderNumber = 10,
 * 	orderDate = SimpleOrderManagement::types::Date!now(),
 * 	shippingAddress = address,
 * 	billingAddress = address,
 * 	customer = user1
 * )
 * 
 * var SimpleOrderManagement::Order order11 = new SimpleOrderManagement::Order(
 * 	orderNumber = 11,
 * 	orderDate = SimpleOrderManagement::types::Date!now(),
 * 	shippingAddress = address,
 * 	billingAddress = address,
 * 	customer = user1
 * )
 * 
 * var SimpleOrderManagement::Order order12 = new SimpleOrderManagement::Order(
 * 	orderNumber = 12,
 * 	orderDate = SimpleOrderManagement::types::Date!now(),
 * 	shippingAddress = address,
 * 	billingAddress = address,
 * 	customer = user1
 * )
 * 
 * var SimpleOrderManagement::Order order13 = new SimpleOrderManagement::Order(
 * 	orderNumber = 13,
 * 	orderDate = SimpleOrderManagement::types::Date!now(),
 * 	shippingAddress = address,
 * 	billingAddress = address,
 * 	customer = user1
 * )
 * 
 * 
 * 
 * 
 * Usage:
 *  1. Rename this file from InitCustomImplementation.java.default to InitCustomImplementation.java
 *  2. Implement method
 *  3. To ignore the generation of InitCustomImplementation.java.default file, put it to .generator-ignore file
 *  4. To inject dao, import @org.osgi.service.component.annotations.* package and use @Reference annotation
 */



@org.osgi.service.component.annotations.Component(immediate = true, service = hu.blackbelt.judo.tatami.itests.simpleordermanagement.operation.simpleordermanagement._default_transferobjecttypes.user.Init.class)
public class InitCustomImplementation implements hu.blackbelt.judo.tatami.itests.simpleordermanagement.operation.simpleordermanagement._default_transferobjecttypes.user.Init {

    @Reference
    CountryDao countryDao;
    @Reference
    UserDao userDao;

    @Reference
    AddressDao addressDao;

    @Reference
    CustomerPrincipalDao customerPrincipalDao;

    @Reference
    OrderDao orderDao;

    @Override
    public void run()  {

        Country hun = countryDao.create(CountryForCreate.builder().withName("Hungary").withCode("HU").build());
        countryDao.create(CountryForCreate.builder().withName("United kingdom").withCode("UK").build());
        countryDao.create(CountryForCreate.builder().withName("Slovakia").withCode("SK").build());


        User user1 = customerPrincipalDao.create(CustomerPrincipalForCreate.builder()
                .withEmail("test1@bb.hu")
                .withName("Test User 1")
                .withGender(Gender.MALE)
                .build()).adaptTo(User.class);

        userDao.createAddresses(user1, AddressForCreate.builder()
                .withCity("Budapest")
                .withPostalCode("1027")
                .withAddressLine1("Ganz utca 16.")
                .withCountry(hun)
                .build()
        );

        User user2 = customerPrincipalDao.create(CustomerPrincipalForCreate.builder()
                .withEmail("test2@bb.hu")
                .withName("Test User 2")
                .withGender(Gender.FEMALE)
                .build()).adaptTo(User.class);

        userDao.createAddresses(user2, AddressForCreate.builder()
                .withCity("Budapest")
                .withPostalCode("1115")
                .withAddressLine1("Bem uta 1.")
                .withCountry(hun)
                .build()
        );

        Order order1 = orderDao.create(OrderForCreate.builder().withOrderNumber(1).withOrderDate(LocalDate.now())
                .withBillingAddress(AddressForCreate.builder()
                        .withCity("Budapest")
                        .withPostalCode("1027")
                        .withAddressLine1("Ganz utca 16.")
                        .withCountry(hun)
                        .build())
                .withShippingAddress(AddressForCreate.builder()
                        .withCity("Budapest")
                        .withPostalCode("1027")
                        .withAddressLine1("Ganz utca 16.")
                        .withCountry(hun)
                        .build())
                .withCustomer(user1).build()
        );

        orderDao.createItems(order1,
            List.of(OrderItemForCreate.builder().withProduct("Prod 1").withQuantity(12).withPrice(13.0).build(),
            OrderItemForCreate.builder().withProduct("Prod 2").withQuantity(44).withPrice(30.0).build(),
            OrderItemForCreate.builder().withProduct("Prod 3").withQuantity(3).withPrice(45.0).build())
        );

        Order order2 = orderDao.create(OrderForCreate.builder().withOrderNumber(2).withOrderDate(LocalDate.now())
                .withBillingAddress(AddressForCreate.builder()
                        .withCity("Budapest")
                        .withPostalCode("1027")
                        .withAddressLine1("Ganz utca 16.")
                        .withCountry(hun)
                        .build())
                .withShippingAddress(AddressForCreate.builder()
                        .withCity("Budapest")
                        .withPostalCode("1027")
                        .withAddressLine1("Ganz utca 16.")
                        .withCountry(hun)
                        .build())
                .withCustomer(user1).build()
        );

        orderDao.createItems(order2,
                List.of(OrderItemForCreate.builder().withProduct("Shifter").withQuantity(12).withPrice(13.0).build(),
                        OrderItemForCreate.builder().withProduct("Lifter").withQuantity(44).withPrice(330.0).build(),
                        OrderItemForCreate.builder().withProduct("Puffer").withQuantity(3).withPrice(444.0).build())
        );

        for (int i = 3; i < 14; i++) {
            orderDao.create(OrderForCreate.builder().withOrderNumber(i).withOrderDate(LocalDate.now())
                    .withBillingAddress(AddressForCreate.builder()
                            .withCity("Budapest")
                            .withPostalCode("1027")
                            .withAddressLine1("Ganz utca 16.")
                            .withCountry(hun)
                            .build())
                    .withShippingAddress(AddressForCreate.builder()
                            .withCity("Budapest")
                            .withPostalCode("1027")
                            .withAddressLine1("Ganz utca 16.")
                            .withCountry(hun)
                            .build())
                    .withCustomer(user1).build()
            );
        }


        //throw new UnsupportedOperationException("Operation not implemented: hu.blackbelt.judo.tatami.itests.simpleordermanagement.osgi.simpleordermanagement._default_transferobjecttypes.user.InitExchangeFunctionsComponent");
    }

}
