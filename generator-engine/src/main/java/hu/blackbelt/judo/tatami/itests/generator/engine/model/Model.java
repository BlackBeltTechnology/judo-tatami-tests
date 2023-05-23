package hu.blackbelt.judo.tatami.itests.generator.engine.model;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.Setter;

import java.util.List;

@Getter
@Setter
@AllArgsConstructor
@Builder
public class Model {
    List<Actor> actors;
}
