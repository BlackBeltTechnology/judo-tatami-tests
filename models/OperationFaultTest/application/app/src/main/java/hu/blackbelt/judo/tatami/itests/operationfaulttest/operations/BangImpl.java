package hu.blackbelt.judo.tatami.itests.operationfaulttest.operations;

import hu.blackbelt.judo.tatami.itests.operationfaulttest.api.operationfaulttest._default_transferobjecttypes.chaos.Chaos;
import hu.blackbelt.judo.tatami.itests.operationfaulttest.api.operationfaulttest.view.divisionbyzerobythorhammer.DivisionByZeroByThorHammer;
import hu.blackbelt.judo.tatami.itests.operationfaulttest.api.operationfaulttest.view.divisionbyzerobythorhammer.DivisionByZeroByThorHammerException;
import hu.blackbelt.judo.tatami.itests.operationfaulttest.operation.operationfaulttest._default_transferobjecttypes.chaos.Bang;
import lombok.extern.slf4j.Slf4j;
import org.osgi.service.component.annotations.Component;

@Component
@Slf4j
public class BangImpl implements Bang {
    @Override
    public void accept(Chaos _this)
            throws DivisionByZeroByThorHammerException {

        DivisionByZeroByThorHammer msg = DivisionByZeroByThorHammer.builder()
                .withKickBack("Hit it hard")
                .build();
        throw new DivisionByZeroByThorHammerException(msg);
    }
}
