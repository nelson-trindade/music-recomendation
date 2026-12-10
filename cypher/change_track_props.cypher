    MATCH (t:Track)
    WHERE t.in_spotify_charts IS NOT NULL OR t.in_deezer_charts IS NOT NULL
    SET
      t.ranking_spotify = coalesce(t.in_spotify_charts, t.ranking_spotify),
      t.ranking_deezer = coalesce(t.in_deezer_charts, t.ranking_deezer)
    REMOVE
      t.in_spotify_charts,
      t.in_deezer_charts;