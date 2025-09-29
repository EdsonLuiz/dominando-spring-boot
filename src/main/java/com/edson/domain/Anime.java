package com.edson.domain;

import lombok.AllArgsConstructor;
import lombok.Getter;

import java.util.List;

@Getter
@AllArgsConstructor
public class Anime {
    private Long id;
    private String name;


    public static List<Anime> getAnimes() {
        Anime anime01 = new Anime(1L, "Anime 01");
        Anime anime02 = new Anime(2L, "Anime 02");
        Anime anime03 = new Anime(3L, "Anime 03");
        Anime anime04 = new Anime(4L, "Anime 04");

        return List.of(anime01, anime02, anime03, anime04);
    }
    
}
