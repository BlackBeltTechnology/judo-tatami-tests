package hu.blackbelt.judo.tatami.itests.actiongrouptest.operations;

import hu.blackbelt.judo.tatami.itests.actiongrouptest.api.actiongrouptest._default_transferobjecttypes.planet.Planet;
import hu.blackbelt.judo.tatami.itests.actiongrouptest.api.actiongrouptest.view.divisionbyzerobythorhammer.DivisionByZeroByThorHammer;
import hu.blackbelt.judo.tatami.itests.actiongrouptest.api.actiongrouptest.view.divisionbyzerobythorhammer.DivisionByZeroByThorHammerException;
import hu.blackbelt.judo.tatami.itests.actiongrouptest.operation.actiongrouptest._default_transferobjecttypes.planet.Bang;
import lombok.extern.slf4j.Slf4j;
import org.osgi.service.component.annotations.Component;

@Component
@Slf4j
public class BangImpl implements Bang {
    @Override
    public void accept(Planet _this)
            throws DivisionByZeroByThorHammerException {

        DivisionByZeroByThorHammer msg = DivisionByZeroByThorHammer.builder()
                .withKickBack("Hit it hard")
                .build();
        throw new DivisionByZeroByThorHammerException(msg);
    }
}
