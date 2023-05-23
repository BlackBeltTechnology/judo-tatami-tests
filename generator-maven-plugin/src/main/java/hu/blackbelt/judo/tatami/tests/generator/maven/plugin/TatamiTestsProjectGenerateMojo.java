package hu.blackbelt.judo.tatami.tests.generator.maven.plugin;

import hu.blackbelt.judo.generator.commons.ModelGenerator;
import hu.blackbelt.judo.generator.commons.TemplateHelperFinder;
import hu.blackbelt.judo.tatami.itests.generator.engine.TatamiTestModelGenerator;
import hu.blackbelt.judo.tatami.itests.generator.engine.TatamiTestsModelGeneratorParameter;
import org.apache.maven.plugin.MojoExecutionException;
import org.apache.maven.plugins.annotations.*;

import java.io.*;
import java.net.*;
import java.util.*;
import java.util.concurrent.atomic.AtomicReference;
import java.util.stream.Collectors;

@Mojo(name = "generate",
        defaultPhase = LifecyclePhase.GENERATE_RESOURCES,
        requiresDependencyResolution = ResolutionScope.COMPILE)
public class TatamiTestsProjectGenerateMojo extends AbstractTatamiTestsProjectMojo {


    @Parameter(property = "type", required = true)
    private String type;


    @Parameter(property = "uris")
    private List<String> uris = new ArrayList<>();

    @Parameter(property = "helpers")
    private List<String> helpers = new ArrayList<>();

    @Parameter(property="templateParameters")
    private HashMap<String, String> templateParameters;

    @Parameter(property="contextAccessor")
    private String contextAccessor;

    @Parameter(property="scanDependencies", defaultValue = "true")
    private Boolean scanDependencies;

    @Parameter(property="validateChecksum", defaultValue = "false")
    private Boolean validateChecksum;

    @Parameter(property="scanPackages")
    private List<String> scanPackages;

    @Override
    public void performExecutionOnEsmParameters(TatamiTestsModelGeneratorParameter.TatamiTestsModelGeneratorParameterBuilder tatamiTestsModelGeneratorParameterBuilder) throws Exception {
        LinkedHashMap<String, URI> uriMap = new LinkedHashMap<>();
        if (uris != null) {
            for (String uri : uris) {
                uriMap.put(uri, getResolvedTemplateDirectory(uri).toURI());
            }
        }

        Collection<Class> resolvedHelpers = new HashSet<>();
        for (String helperClass : helpers) {
            try {
                Class clazz = Thread.currentThread().getContextClassLoader().loadClass(helperClass);
                resolvedHelpers.add(clazz);
            } catch (Exception e) {
                getLog().error("Could not load helper class: " + helperClass);
            }
        }

        AtomicReference<Class> contextAccessorClass = new AtomicReference<>();

        if (scanDependencies) {
            getLog().debug("Scanning classpath for helpers...");
            try {
                Collection<Class> scannedHelpers = TemplateHelperFinder.collectHelpersAsClass(scanPackages, Thread.currentThread().getContextClassLoader());
                for (Class helper : scannedHelpers) {
                    getLog().debug("Helper found: " + helper.getName());
                }
                if (scannedHelpers.size() == 0) {
                    getLog().warn("No class with @TemplateHelper found");
                }
                resolvedHelpers.addAll(scannedHelpers);
            } catch (IOException e) {
                throw new MojoExecutionException("Could not scan dependencies", e);
            }

            if (contextAccessor == null || contextAccessor.isBlank()) {
                TemplateHelperFinder.findContextAccessorAsClass(scanPackages, Thread.currentThread().getContextClassLoader()).ifPresent(c -> {
                    getLog().debug("ContextAccessor class found: " + c.getName());
                    contextAccessorClass.set(c);
                });
            }
        }

        if (contextAccessor != null && !"".equals(contextAccessor.trim())) {
            try {
                contextAccessorClass.set(Thread.currentThread().getContextClassLoader().loadClass(contextAccessor));
            } catch (Exception e) {
                throw new IllegalArgumentException("Could not load contextAccessor class: " + contextAccessor, e);
            }
        }

        Map<String, Object> extras = project.getProperties().entrySet().stream().collect(
                Collectors.toMap(
                        e -> String.valueOf(e.getKey()),
                        e -> e.getValue(),
                        (prev, next) -> next, HashMap::new
                ));

        extras.putAll(repoSession.getConfigProperties());
        extras.putAll(templateParameters);


        tatamiTestsModelGeneratorParameterBuilder.generatorContext(ModelGenerator.createGeneratorContext(
                        ModelGenerator.CreateGeneratorContextArgument.builder()
                                .descriptorName(type)
                                .uris(uriMap)
                                .helpers(resolvedHelpers)
                                .contextAccessor(contextAccessorClass.get())
                                .build()))
                .validateChecksum(validateChecksum)
                .extraContextVariables(() -> extras);

        TatamiTestModelGenerator.generateToDirectory(tatamiTestsModelGeneratorParameterBuilder);
    }
}
