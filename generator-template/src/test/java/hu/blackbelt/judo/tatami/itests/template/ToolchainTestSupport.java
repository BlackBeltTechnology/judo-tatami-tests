package hu.blackbelt.judo.tatami.itests.template;

import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.concurrent.TimeUnit;
import java.util.stream.Stream;

/**
 * Shared glue of the project-local toolchain static checks (change project-local-toolchain, JNG-6469): where the
 * repository and its reference projects are, how bytes and git state are read, and the ESM template that owns the
 * defaults the generator-template duplicates.
 */
final class ToolchainTestSupport {

    /** Constants of the ESM fullstack template that the generator-template duplicates (single source of truth there). */
    static final String ESM_HELPER = "hu.blackbelt.judo.esm.fullstack.project.archetype.StoredVariableHelper";

    /** Directory of the generator-template resources that hold the reference project root templates. */
    static final String TEMPLATE_DIR = "generator-template/src/main/resources/models/model";

    private ToolchainTestSupport() {
    }

    /** Repository root: the parent of the module that runs the test (surefire sets {@code basedir}). */
    static Path repoRoot() {
        String basedir = System.getProperty("basedir", System.getProperty("user.dir"));
        return Path.of(basedir).toAbsolutePath().normalize().getParent();
    }

    /** The local-only playground model: never committed, never a reference project. */
    static final String SANDBOX = "Sandbox";

    /**
     * Reference projects: every committed (or new, not ignored) {@code models/<Name>/judo.sh}, except the
     * local-only {@code Sandbox}.
     */
    static List<Path> referenceProjects() throws IOException, InterruptedException {
        GitResult result = git("ls-files", "--cached", "--others", "--exclude-standard", "--", "models/*/judo.sh");
        if (result.exitCode() != 0) {
            throw new IllegalStateException("git ls-files failed: " + result.output());
        }
        return result.output().lines().map(String::strip).filter(line -> !line.isEmpty())
                .map(line -> repoRoot().resolve(line).getParent())
                .filter(dir -> !SANDBOX.equals(dir.getFileName().toString()))
                .filter(dir -> Files.isRegularFile(dir.resolve("judo.sh"))).distinct().sorted().toList();
    }

    static String text(Path file) throws IOException {
        return new String(Files.readAllBytes(file), StandardCharsets.UTF_8);
    }

    /** Resource of the ESM template root jar (test classpath), or {@code null} when it is not there. */
    static byte[] esmRootResource(String name) throws IOException {
        try (InputStream in = ToolchainTestSupport.class.getClassLoader().getResourceAsStream(name)) {
            return in == null ? null : in.readAllBytes();
        }
    }

    /** A {@code DEFAULT_*} constant of the ESM template helper. */
    static String esmDefault(String constant) throws ReflectiveOperationException {
        return (String) Class.forName(ESM_HELPER).getField(constant).get(null);
    }

    /** Runs git in the repository root; fails the test on a missing git, returns {@code exit code + output}. */
    static GitResult git(String... args) throws IOException, InterruptedException {
        List<String> command = new java.util.ArrayList<>();
        command.add("git");
        command.addAll(List.of(args));
        Process process = new ProcessBuilder(command).directory(repoRoot().toFile()).redirectErrorStream(true).start();
        String output = new String(process.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        if (!process.waitFor(60, TimeUnit.SECONDS)) {
            process.destroyForcibly();
            throw new IllegalStateException("git " + String.join(" ", args) + " timed out");
        }
        return new GitResult(process.exitValue(), output);
    }

    record GitResult(int exitCode, String output) {
    }

    /** {@code true} when every line of the content ends with CRLF (no bare LF, no bare CR). */
    static boolean allCrlf(String content) {
        return !content.isEmpty() && content.replace("\r\n", "").indexOf('\n') < 0
                && content.replace("\r\n", "").indexOf('\r') < 0;
    }
}
