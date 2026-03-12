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

package hu.blackbelt.judo.tatami.itests.operationparameterstest.custom.operationparameterstest._default_transferobjecttypes.gardener;

import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.lawn.Lawn;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.lawn.LawnDao;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.lawn.LawnForCreate;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.lawninfo.LawnInfoDao;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.types.purpose.Purpose;
import org.osgi.service.component.annotations.Reference;

import java.time.LocalDate;
import java.util.UUID;

/**
 * 
 * 
 * /*
 * var OperationParametersTest::Lawn lawn
 * if (input.id != 0) {
 * 	lawn = OperationParametersTest::Lawn!filter(l | l.id == input.id)!any()
 * }
 * 
 * if (lawn!isUndefined()) {
 * 	var OperationParametersTest::types::Integer number = OperationParametersTest::Lawn!max(g | g.id)
 * 	lawn = new OperationParametersTest::Lawn(id = number + 1)
 * }
 * 
 * if (input.address!isUndefined()){
 * 	lawn.address = "11 Silver Square, Orchid Town"
 * } else {
 * 	lawn.address = input.address
 * }
 * 
 * 
 * lawn.lastMowingDate = OperationParametersTest::types::Date!now()
 * 
 * 
 * if (input.purpose!isUndefined()){
 * 	lawn.purpose = OperationParametersTest::types::Purpose#picnic
 * } else {
 * 	lawn.purpose = input.purpose
 * }

import org.osgi.service.component.annotations.Reference;*
 * Usage:
 *  1. Rename this file from MownTheLawnCustomImplementation.java.default to MownTheLawnCustomImplementation.java
 *  2. Implement method
 *  3. To ignore the generation of MownTheLawnCustomImplementation.java.default file, put it to .generator-ignore file
 *  4. To inject dao, import @org.osgi.service.component.annotations.* package and use @Reference annotation
 */
@org.osgi.service.component.annotations.Component(immediate = true, service = hu.blackbelt.judo.tatami.itests.operationparameterstest.operation.operationparameterstest._default_transferobjecttypes.gardener.MownTheLawn.class)
public class MownTheLawnCustomImplementation implements hu.blackbelt.judo.tatami.itests.operationparameterstest.operation.operationparameterstest._default_transferobjecttypes.gardener.MownTheLawn {

    @Reference
    LawnDao lawnDao;

    @Override
    public void accept(hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.gardener.Gardener _this, hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.lawn.Lawn input)  {
        Lawn lawn = input;
        if (input.getId( ) == null) {
            lawn = lawnDao.create(LawnForCreate.builder().withId(UUID.randomUUID().toString()).build());
        }
        if (input.getAddress() == null || input.getAddress().isEmpty()) {
            lawn.setAddress("11 Silver Square, Orchid Town");
        }
        if (input.getPurpose() == null || input.getPurpose().isEmpty()) {
            lawn.setPurpose(Purpose.picnic);
        }
        lawn.setLastMowingDate(LocalDate.now());

        lawnDao.update(lawn);
    }

}
