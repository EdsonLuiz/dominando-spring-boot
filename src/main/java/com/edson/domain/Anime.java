package com.edson.domain;

import java.util.List;

public class Anime {
    private Long id;
    private String name;

    public Anime(final Long id, final String name) {
        this.id = id;
        this.name = name;
    }

    public static List<Anime> getAnimes() {
        Anime anime01 = new Anime(1L, "Anime 01");
        Anime anime02 = new Anime(2L, "Anime 02");
        Anime anime03 = new Anime(3L, "Anime 03");
        Anime anime04 = new Anime(4L, "Anime 04");

        return List.of(anime01, anime02, anime03, anime04);
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    
}
