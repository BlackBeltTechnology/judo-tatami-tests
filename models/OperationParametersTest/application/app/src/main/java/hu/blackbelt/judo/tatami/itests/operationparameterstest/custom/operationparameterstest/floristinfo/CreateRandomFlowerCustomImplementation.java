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

package hu.blackbelt.judo.tatami.itests.operationparameterstest.custom.operationparameterstest.floristinfo;

import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.flowerinfo.FlowerInfoDao;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.flowerinfo.FlowerInfoForCreate;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.types.flowertype.FlowerType;
import org.osgi.service.component.annotations.Reference;

/**
 * 
 * 
 * // SDK
 * 
 * Usage:
 *  1. Rename this file from CreateRandomFlowerCustomImplementation.java.default to CreateRandomFlowerCustomImplementation.java
 *  2. Implement method
 *  3. To ignore the generation of CreateRandomFlowerCustomImplementation.java.default file, put it to .generator-ignore file
 *  4. To inject dao, import @org.osgi.service.component.annotations.* package and use @Reference annotation
 */
@org.osgi.service.component.annotations.Component(immediate = true, service = hu.blackbelt.judo.tatami.itests.operationparameterstest.operation.operationparameterstest.floristinfo.CreateRandomFlower.class)
public class CreateRandomFlowerCustomImplementation implements hu.blackbelt.judo.tatami.itests.operationparameterstest.operation.operationparameterstest.floristinfo.CreateRandomFlower {
    @Reference
    FlowerInfoDao flowerInfoDao;

    @Override
    public hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.flowerinfo.FlowerInfo get()  {
        return flowerInfoDao.create(FlowerInfoForCreate.builder().withType(FlowerType.Rose).withColour("white static op").build());
    }

}
