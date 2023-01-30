package hu.blackbelt.judo.tatami.itests.operationfaulttest.operations;

import lombok.extern.slf4j.Slf4j;
import org.osgi.service.component.annotations.Component;
import sdk.operationfaulttest.view.*;

import java.time.LocalDate;

@Component
@Slf4j
public class CreateStaticChaos implements operation.operationfaulttest.view.ChaosEmitter.CreateStaticChaos {

    public Entropy apply(MagicWand input) throws
            StackOverflowInBigBang.Exception,
            DivisionByZeroByThorHammer.Exception {

        log.info("Calling op");

        if (input.getPerform() == null) {
            return sdk.operationfaulttest.view.Entropy.builder()
                    .withOhh("Test")
                    .build();
        } else if (input.getPerform() == GenesysType.StackOverflowInBingBang) {
            StackOverflowInBigBang msg = StackOverflowInBigBang.builder()
                    .withGameOfLifeMessage("Test")
                    .withGodExists(false)
                    .withTheDateOfGenesis(LocalDate.now())
                    .build();

            throw new StackOverflowInBigBang.Exception(msg);
        } else if (input.getPerform() == GenesysType.DivisionByZeroByThorHammer) {
            DivisionByZeroByThorHammer msg = DivisionByZeroByThorHammer.builder()
                    .withKickBack("Test")
                    .build();

            throw new DivisionByZeroByThorHammer.Exception(msg);
        }
        return null;
    }

}
