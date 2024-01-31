package hu.blackbelt.judo.tatami.itests.template;

import hu.blackbelt.judo.generator.commons.StaticMethodValueResolver;
import hu.blackbelt.judo.generator.commons.annotations.TemplateHelper;
import hu.blackbelt.judo.tatami.itests.generator.engine.model.Model;

import java.util.List;

@TemplateHelper
public class ModelHelper extends StaticMethodValueResolver {

    public static String string(String str) {
        return str;
    }

    public static String pathName(String fqName) {
        return fqName
                .replaceAll("\\.", "__")
                .replaceAll("::", "__")
                .replaceAll("#", "__")
                .replaceAll("/", "__")
                .replaceAll("([a-z])([A-Z]+)", "$1_$2")
                .toLowerCase();
    }
    public static String urlName(String fqName) {
        return fqName
                .replaceAll("\\.", "/")
                .replaceAll("::", "/")
                .replaceAll("#", "/");
    }
    public static String envName(String fqName) {
        return fqName
                .replaceAll("\\.", "_")
                .replaceAll("::", "_")
                .replaceAll("/", "/")
                .toUpperCase();
    }

    public static List<Model> generateGitIgnore(List<Model> models) {
        return models.stream().filter(model -> model.getSkipGitIgnore() == null || !model.getSkipGitIgnore()).toList();
    }

    public static boolean hasTest(Model model) {
        return model.getCypressTest() != null && model.getCypressTest() || model.getPlaywrightTest() != null && model.getPlaywrightTest();
    }
}
