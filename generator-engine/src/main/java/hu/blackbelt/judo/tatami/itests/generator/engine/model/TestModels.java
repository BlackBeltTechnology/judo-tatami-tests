package hu.blackbelt.judo.tatami.itests.generator.engine.model;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.dataformat.yaml.YAMLFactory;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.Setter;
import lombok.extern.slf4j.Slf4j;

import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.net.URL;
import java.util.ArrayList;
import java.util.List;

@Getter
@Setter
@AllArgsConstructor
@Builder
@Slf4j
public class TestModels {

    @Builder.Default
    List<Model> models = new ArrayList<>();


    public static TestModels loadYamlURL(URL yaml) throws IOException {
        ObjectMapper mapper = new ObjectMapper(new YAMLFactory());
        mapper.enable(DeserializationFeature.ACCEPT_EMPTY_ARRAY_AS_NULL_OBJECT);
        TestModels model = null;
        try {
            InputStream is = yaml.openStream();
            model = mapper.readValue(is, new TypeReference<TestModels>(){});
            if (model.getModels() == null) {
                model.setModels(new ArrayList<>());
            }
        } catch (FileNotFoundException e) {
            log.warn("Yaml file not defined: " + yaml.toString());
        } catch (IOException e) {
            throw new IllegalArgumentException("Yaml file read error: " + yaml.toString(), e);
        }
        return model;
    }

}
