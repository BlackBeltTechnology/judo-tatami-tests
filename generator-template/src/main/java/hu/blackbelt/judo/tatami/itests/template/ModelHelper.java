package hu.blackbelt.judo.tatami.itests.template;

import hu.blackbelt.judo.generator.commons.StaticMethodValueResolver;
import hu.blackbelt.judo.generator.commons.annotations.TemplateHelper;
import hu.blackbelt.judo.tatami.itests.generator.engine.model.Actor;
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
                .replaceAll("/", "_")
                .toUpperCase();
    }

    public static String modelName(String actorName) {
        return actorName.split("::", 2)[0];
    }

    public static String actorPath(String actorName) {
        String[] parts = actorName.split("::", 2);
        return urlName(parts.length == 2 ? parts[1] : parts[0]);
    }

    public static List<Actor> testActors(List<Model> models) {
        return models.stream()
                .filter(model -> Boolean.TRUE.equals(model.getPlaywrightTest()))
                .flatMap(model -> model.getActors().stream())
                .filter(actor -> Boolean.TRUE.equals(actor.getTestActor()))
                .toList();
    }

    public static List<Model> generateGitIgnore(List<Model> models) {
        return models.stream().filter(model -> model.getSkipGitIgnore() == null || !model.getSkipGitIgnore()).toList();
    }

}
