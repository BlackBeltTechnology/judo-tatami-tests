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
