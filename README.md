# Projeto Recomendação de música usando grafos

## Objetivo

Como um dos projetos do bootcamp da neo4j, foi proposto o desafio de modelar e criar um sistema de recomendação de música usando grafos. O escopo desta atividade envolve desde a modelagem a apresentação de queries ou outras estratégias que impliquem em recomendar novas música a um usuário com base em certo critérios

## Modelagem dos dados

Usando base de dados abertos do Kaggle como esta do [Spotify](https://www.kaggle.com/datasets/nelgiriyewithana/top-spotify-songs-2023), propõem-se a seguinte modelagem.

![Modelo](/documentation/img/model.svg)


## Base de dados

Os dados utilizados estão em formato CSV na pasta data e foram carregados usando LOAD CSV.

```Cypher
MATCH (a:Artist {name: "Taylor Swift"})-[s:SIGNS]->(t:Track)
RETURN a, s, t
```

## Consultas

Com base em uma música de um dado artista, pode-se recomendar outras cantadas por ele(a) ordenadas pelo ranking do spotify ou do Deezer por exemplo.

```Cypher
MATCH (:Artist {name: "Taylor Swift"})-[:SIGNS]->(t:Track)
WHERE t.name <> "Maroon"
RETURN t.name, t.ranking_spotify, t.release_date
ORDER BY t.ranking_spotify
```

Ou ainda se este artista fez algum canção em parceira com outros, pode-se sugerir o nome dele

```Cypher
MATCH (principal:Artist {name: "Taylor Swift"})-[:SIGNS]->(t:Track)<-[ :SIGNS]-(coartist:Artist)
RETURN coartist.name, principal.name, t.name, t.ranking_spotify, t.release_date
```

Além das música solo dele(a)

```Cypher
MATCH (:Artist {name: "Ed Sheeran"})-[:SIGNS]->(t:Track)
WHERE COUNT { (:Artist)-[:SIGNS]->(t) } = 1
RETURN t.name, t.ranking_spotify, t.release_date;
```

