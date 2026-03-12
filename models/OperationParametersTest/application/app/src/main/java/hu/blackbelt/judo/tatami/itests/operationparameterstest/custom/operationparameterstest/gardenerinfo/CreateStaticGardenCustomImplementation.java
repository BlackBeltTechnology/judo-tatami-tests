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

package hu.blackbelt.judo.tatami.itests.operationparameterstest.custom.operationparameterstest.gardenerinfo;

import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.gardenerinfo.GardenerInfoDao;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.gardeninfo.GardenInfoBuilder;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.gardeninfo.GardenInfoDao;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.gardeninfo.GardenInfoForCreate;
import org.osgi.service.component.annotations.Reference;

import java.util.UUID;

/**
 * 
 * 
 * // SDK
 * 
 * Usage:
 *  1. Rename this file from CreateStaticGardenCustomImplementation.java.default to CreateStaticGardenCustomImplementation.java
 *  2. Implement method
 *  3. To ignore the generation of CreateStaticGardenCustomImplementation.java.default file, put it to .generator-ignore file
 *  4. To inject dao, import @org.osgi.service.component.annotations.* package and use @Reference annotation
 */
@org.osgi.service.component.annotations.Component(immediate = true, service = hu.blackbelt.judo.tatami.itests.operationparameterstest.operation.operationparameterstest.gardenerinfo.CreateStaticGarden.class)
public class CreateStaticGardenCustomImplementation implements hu.blackbelt.judo.tatami.itests.operationparameterstest.operation.operationparameterstest.gardenerinfo.CreateStaticGarden {
    @Reference
    GardenInfoDao gardenInfoDao;

    @Override
    public hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.gardeninfo.GardenInfo apply(hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.gardenplan.GardenPlan input)  {
        return gardenInfoDao.create(GardenInfoForCreate.builder().withId(UUID.randomUUID().toString()).withAddress(input.getAddress().orElse("")).build());
    }

}
