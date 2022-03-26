package hu.blackbelt.judo.tatami.itests.operationfaulttest.operations;

import lombok.extern.slf4j.Slf4j;
import operation.operationfaulttest.Chaos.Bang;
import org.osgi.service.component.annotations.Component;
import sdk.operationfaulttest._default_transferobjecttypes.Chaos;
import sdk.operationfaulttest.view.DivisionByZeroByThorHammer;

@Component
@Slf4j
public class BangImpl implements Bang {
    @Override
    public void accept(Chaos _this)
            throws DivisionByZeroByThorHammer.Exception {

        DivisionByZeroByThorHammer msg = DivisionByZeroByThorHammer.builder()
                .withKickBack("Hit it hard")
                .build();
        throw new DivisionByZeroByThorHammer.Exception(msg);
    }
}
