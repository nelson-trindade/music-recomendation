// 1. (Opcional, recomendado) Constraints para evitar duplicatas e acelerar o MERGE
CREATE CONSTRAINT track_name_unique IF NOT EXISTS
FOR (t:Track) REQUIRE t.name IS UNIQUE;
  
CREATE CONSTRAINT artist_name_unique IF NOT EXISTS
FOR (a:Artist) REQUIRE a.name IS UNIQUE;
  
// 2. Importação via LOAD CSV
LOAD CSV WITH HEADERS FROM 'file:///spotify-2023.csv' AS row
WITH row
WHERE row.track_name IS NOT NULL AND row.`artist(s)_name` IS NOT NULL
  
MERGE (t:Track {name: trim(row.track_name)})
SET
    t.release_date = CASE
        WHEN row.released_day IS NOT NULL AND row.released_month IS NOT NULL AND row.released_year IS NOT NULL           
        THEN date({
          year: toInteger(row.released_year),
          month: toInteger(row.released_month),
          day: toInteger(row.released_day)
        })
        ELSE null
    END,
    t.in_spotify_charts = toInteger(row.in_spotify_charts),
    t.in_deezer_charts = toInteger(row.in_deezer_charts)
  
WITH t, split(row.`artist(s)_name`, ',') AS artists
UNWIND artists AS artist_name                                                                                        
WITH t, trim(artist_name) AS clean_artist_name                                                                       
WHERE clean_artist_name <> ''                                                                                        
                                                                                                                         
MERGE (a:Artist {name: clean_artist_name})                                                                           
MERGE (a)-[:SIGNS]->(t);