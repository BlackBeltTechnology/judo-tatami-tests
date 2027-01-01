package hu.blackbelt.judo.tatami.itests.template;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

/**
 * The frontend modules are served at {@code /<model>/<actor>} where the actor is its simple name
 * ({@code Web-ContextPath} of the ESM fullstack template). The Playwright workflow must open the same path.
 */
class ModelHelperTest {

    @Test
    void actorPathIsTheSimpleNameOfTheActor() {
        assertEquals("Actor", ModelHelper.actorPath("RelationTest::Actor"));
        assertEquals("God", ModelHelper.actorPath("ActionGroupTest::God::God"));
        assertEquals("Actor", ModelHelper.actorPath("CRUDActionsTest::actors::Actor"));
        assertEquals("Actor", ModelHelper.actorPath("Actor"));
    }
}
