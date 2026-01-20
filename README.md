

# Схема БД музыкального сервиса

![ERD](music_schema.png)

**8 таблиц:**
- `genres` - жанры
- `artists` - исполнители
- `albums` - альбомы  
- `tracks` - треки
- `collections` - сборники
- `genre_artist` - жанр ↔ исполнитель (M:N)
- `artist_album` - исполнитель ↔ альбом (M:N)
- `collection_track` - сборник ↔ трек (M:N)

## SQL-запросы
[Схема БД PostgreSQL](schema.sql)

