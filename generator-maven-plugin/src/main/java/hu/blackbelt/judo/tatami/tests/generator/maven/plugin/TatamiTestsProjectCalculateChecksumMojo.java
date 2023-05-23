package hu.blackbelt.judo.tatami.tests.generator.maven.plugin;

import hu.blackbelt.judo.tatami.itests.generator.engine.TatamiTestModelGenerator;
import hu.blackbelt.judo.tatami.itests.generator.engine.TatamiTestsModelGeneratorParameter;
import org.apache.maven.plugins.annotations.LifecyclePhase;
import org.apache.maven.plugins.annotations.Mojo;
import org.apache.maven.plugins.annotations.ResolutionScope;

@Mojo(name = "checksum",
        defaultPhase = LifecyclePhase.GENERATE_RESOURCES,
        requiresDependencyResolution = ResolutionScope.COMPILE)
public class TatamiTestsProjectCalculateChecksumMojo extends AbstractTatamiTestsProjectMojo {

    @Override
    public void performExecutionOnEsmParameters(TatamiTestsModelGeneratorParameter.TatamiTestsModelGeneratorParameterBuilder psmGeneratorParameterBuilder) throws Exception {
        TatamiTestModelGenerator.recalculateChecksumForDirectory(psmGeneratorParameterBuilder);
    }
}
