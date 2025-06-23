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
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.gardenerinfo.GardenerInfoForCreate;
import org.osgi.service.component.annotations.Reference;

/**
 * 
 * 
 * // SDK
 * 
 * Usage:
 *  1. Rename this file from CreateStaticGardenerCustomImplementation.java.default to CreateStaticGardenerCustomImplementation.java
 *  2. Implement method
 *  3. To ignore the generation of CreateStaticGardenerCustomImplementation.java.default file, put it to .generator-ignore file
 *  4. To inject dao, import @org.osgi.service.component.annotations.* package and use @Reference annotation
 */
@org.osgi.service.component.annotations.Component(immediate = true, service = hu.blackbelt.judo.tatami.itests.operationparameterstest.operation.operationparameterstest.gardenerinfo.CreateStaticGardener.class)
public class CreateStaticGardenerCustomImplementation implements hu.blackbelt.judo.tatami.itests.operationparameterstest.operation.operationparameterstest.gardenerinfo.CreateStaticGardener {
    @Reference
    GardenerInfoDao gardenerInfoDao;

    @Override
    public hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.gardenerinfo.GardenerInfo apply(hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.gardenerinfo.GardenerInfo input)  {
        return gardenerInfoDao.create(GardenerInfoForCreate.builder().withName(input.getName().orElse("") + " Static Op").build());
    }

}
