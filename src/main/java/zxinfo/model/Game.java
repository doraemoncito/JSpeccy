package zxinfo.model;

import lombok.Builder;
import lombok.Singular;
import lombok.Value;

import java.util.List;

/** Holds a ZXInfo game entry and the catalogue metadata used to distinguish similarly named downloads. */
@Value
@Builder(builderMethodName = "aGame", setterPrefix = "with", toBuilder = true)
public class Game {

    String id;
    String title;
    String machineType;
    String releaseDate;
    String genre;

    /** Creator credits are retained in API order for display alongside the game title. */
    @Singular("author")
    List<String> authors;

    /** Publisher credits include unique labels from both the entry and its individual releases. */
    @Singular("publisher")
    List<String> publishers;

    /** Languages are derived from supplemental downloads, such as documentation and instructions. */
    @Singular("downloadLanguage")
    List<String> downloadLanguages;

    /** Supported downloadable files belonging to this game entry. */
    @Singular
    List<GameFile> gameFiles;

}
