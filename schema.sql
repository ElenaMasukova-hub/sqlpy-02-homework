DROP TABLE IF EXISTS collection_track CASCADE;
DROP TABLE IF EXISTS genre_artist CASCADE;
DROP TABLE IF EXISTS artist_album CASCADE;
DROP TABLE IF EXISTS tracks CASCADE;
DROP TABLE IF EXISTS collections CASCADE;
DROP TABLE IF EXISTS albums CASCADE;
DROP TABLE IF EXISTS artists CASCADE;
DROP TABLE IF EXISTS genres CASCADE;

CREATE TABLE genres (
    genre_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL
);

CREATE TABLE artists (
    artist_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL
);

CREATE TABLE albums (
    album_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    release_year INTEGER CHECK (release_year > 1900)
);

CREATE TABLE tracks (
    track_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    duration INTEGER CHECK (duration > 0),
    album_id INTEGER REFERENCES albums(album_id)
);

CREATE TABLE collections (
    collection_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    release_year INTEGER CHECK (release_year > 1900)
);

CREATE TABLE genre_artist (
    genre_id INTEGER REFERENCES genres(genre_id),
    artist_id INTEGER REFERENCES artists(artist_id),
    PRIMARY KEY (genre_id, artist_id)
);

CREATE TABLE artist_album (
    artist_id INTEGER REFERENCES artists(artist_id),
    album_id INTEGER REFERENCES albums(album_id),
    PRIMARY KEY (artist_id, album_id)
);

CREATE TABLE collection_track (
    collection_id INTEGER REFERENCES collections(collection_id),
    track_id INTEGER REFERENCES tracks(track_id),
    PRIMARY KEY (collection_id, track_id)
);