package hu.blackbelt.judo.tatami.itests.template;

import static hu.blackbelt.judo.tatami.itests.template.ToolchainTestSupport.TEMPLATE_DIR;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.ArrayList;
import java.util.List;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

/**
 * Line endings of the generator-template sources (change project-local-toolchain, JNG-6469, test-plan TP-16): the
 * Windows batch templates are stored CRLF and the shell script templates LF, whatever {@code core.autocrlf} says on the
 * machine that checks the repository out. Read from the git index with {@code git ls-files --eol}, plus the repository
 * {@code .gitattributes} that keeps it that way.
 */
class TemplateLineEndingsTest {

    private static final List<String> CRLF_TEMPLATES = List.of(TEMPLATE_DIR + "/mvnw.cmd.hbs",
            TEMPLATE_DIR + "/pnpmw.cmd.hbs");
    private static final List<String> LF_TEMPLATES = List.of(TEMPLATE_DIR + "/mvnw.hbs", TEMPLATE_DIR + "/pnpmw.hbs",
            TEMPLATE_DIR + "/judo.sh.hbs");

    /** {@code i/<eol>} column of {@code git ls-files --eol} for a tracked path, or the raw output when untracked. */
    private static String indexEol(String path) throws Exception {
        String line = ToolchainTestSupport.git("ls-files", "--eol", "--", path).output().trim();
        return line.isEmpty() ? "untracked" : line.split("\\s+")[0];
    }

    @Test
    @DisplayName("TP-16 .cmd templates are stored CRLF in the index")
    void cmdTemplatesAreCrlf() throws Exception {
        for (String path : CRLF_TEMPLATES) {
            assertEquals("i/crlf", indexEol(path), path);
        }
    }

    @Test
    @DisplayName("TP-16 script templates are stored LF in the index")
    void scriptTemplatesAreLf() throws Exception {
        List<String> scripts = new ArrayList<>(LF_TEMPLATES);
        scripts.add(TEMPLATE_DIR + "/mvn/wrapper/maven-wrapper.properties.hbs");
        for (String path : scripts) {
            assertEquals("i/lf", indexEol(path), path);
        }
    }

    @Test
    @DisplayName("TP-16 repository .gitattributes holds the line ending rules")
    void gitattributesRules() throws Exception {
        String attributes = ToolchainTestSupport.text(ToolchainTestSupport.repoRoot().resolve(".gitattributes"));
        List<String> rules = attributes.lines().map(String::trim).toList();
        for (String rule : List.of("*.cmd text eol=crlf", "*.cmd.hbs -text", "mvnw.hbs text eol=lf",
                "pnpmw.hbs text eol=lf", "judo.sh.hbs text eol=lf", "*.sh.hbs text eol=lf", "*.sh text eol=lf",
                "mvnw text eol=lf", "pnpmw text eol=lf")) {
            assertTrue(rules.contains(rule), ".gitattributes lacks rule: " + rule);
        }
        assertFalse(attributes.contains("\r"), ".gitattributes itself is LF");
    }

    @Test
    @DisplayName("TP-16 the .gitattributes rules resolve to the right attributes")
    void attributesResolve() throws Exception {
        String cmd = ToolchainTestSupport.git("check-attr", "text", "eol", "--", TEMPLATE_DIR + "/mvnw.cmd.hbs").output();
        assertTrue(cmd.contains("text: unset"), "*.cmd.hbs is stored byte for byte: " + cmd);
        String script = ToolchainTestSupport.git("check-attr", "eol", "--", TEMPLATE_DIR + "/judo.sh.hbs").output();
        assertTrue(script.contains("eol: lf"), "judo.sh.hbs is LF: " + script);
    }
}
