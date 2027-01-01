package hu.blackbelt.judo.tatami.itests.template;

import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/**
 * The aggregated Karaf modules only use what Karaf 4.5 has (change karaf45-jakarta-runtime, JNG-6548). They are built
 * with {@code -Ddist=true} only, so without this test a leftover shows no earlier than in the last CI step.
 */
class KarafRuntimeTest {

    private static final String SPRING_LEGACY =
            "mvn:hu.blackbelt.judo.platform/judo-platform-karaf-features/${judo-platform-version}/xml/features-spring-legacy";

    @ParameterizedTest
    @ValueSource(strings = {
        "generator-template/src/main/resources/karaf-features/src/main/feature/feature.xml.hbs",
        "karaf-features/src/main/feature/feature.xml"})
    void featureDoesNotUsePaxCdi(String file) throws IOException {
        assertFalse(read(file).contains("pax-cdi"), file + ": Karaf 4.5 has no pax-cdi features");
    }

    /** The generated REST bundles import the annotations ({@code generateOpenApiAnnotations}), the platform has none. */
    @ParameterizedTest
    @ValueSource(strings = {
        "generator-template/src/main/resources/karaf-features/src/main/feature/feature.xml.hbs",
        "karaf-features/src/main/feature/feature.xml"})
    void featureProvidesSwaggerAnnotations(String file) throws IOException {
        assertTrue(read(file).contains("<bundle>mvn:io.swagger.core.v3/swagger-annotations/"),
                file + ": swagger-annotations is missing, the REST bundles do not resolve");
    }

    @ParameterizedTest
    @ValueSource(strings = {
        "generator-template/src/main/resources/karaf-features/pom.xml.hbs",
        "karaf-features/pom.xml",
        "karaf-offline/pom.xml"})
    void springComesFromThePlatform(String file) throws IOException {
        String pom = read(file);
        assertTrue(pom.contains(SPRING_LEGACY), file + ": Spring 5.3 repository of the platform is missing");
        assertFalse(pom.contains("<artifactId>spring-legacy</artifactId>"), file + ": Karaf 4.5 has no spring-legacy");
    }

    @Test
    void offlineKarafDoesNotOfferOldJaxb() throws IOException {
        String pom = read("karaf-offline/pom.xml");
        assertTrue(pom.contains("assembly/etc/jre.properties") && pom.contains("<token>[ \\t]*javax\\.xml\\.bind"),
                "karaf-offline must remove the old JAXB packages from etc/jre.properties");
    }

    /** Log4j reads {@code log4j2.<name>.<key>} as a component without a type and drops the whole configuration. */
    @Test
    void loggingPatternIsNotAComponent() throws IOException {
        assertFalse(read("karaf-offline/src/main/resources/etc/org.ops4j.pax.logging.cfg").contains("log4j2.out.pattern"),
                "Karaf 4.5 calls the pattern log4j2.outpattern; with the old name nothing is logged");
    }

    private static String read(String file) throws IOException {
        return ToolchainTestSupport.text(ToolchainTestSupport.repoRoot().resolve(file));
    }
}
