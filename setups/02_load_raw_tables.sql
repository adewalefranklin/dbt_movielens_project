-- COPY INTO raw tables

CREATE OR REPLACE TABLE ratings_raw(
                                  userId INTEGER,
                                  movieId INTEGER,
                                  rating FLOAT,
                                  timestamp timestamp
                                  
 )

 COPY INTO ratings_raw
 FROM '@netflixstage/ratings.csv'
 FILE_FORMAT = csv_movielens


select* from ratings_raw limit 5


 CREATE OR REPLACE TABLE tags_raw(
                                  userId INTEGER,
                                  movieId INTEGER,
                                  tag STRING,
                                  timestamp timestamp
                                  
 )

 COPY INTO tags_raw
 FROM '@netflixstage/tags.csv'
 FILE_FORMAT = csv_movielens
 ON_ERROR = 'CONTINUE'

select* from tags_raw limit 5


 CREATE OR REPLACE TABLE links_raw(
                                  movieId INTEGER,
                                  imdbId INTEGER,
                                  tmdbId INTEGER
                                  
 )

 COPY INTO links_raw
 FROM '@netflixstage/links.csv'
 FILE_FORMAT = csv_movielens
 ON_ERROR = 'CONTINUE'

SELECT* FROM LINKS_RAW LIMIT 5


 CREATE OR REPLACE TABLE genome_tags_raw(
                                 tagId INTEGER,
                                 tag STRING
                                
                                  
 )

 COPY INTO genome_tags_raw
 FROM '@netflixstage/genome-tags.csv'
 FILE_FORMAT = csv_movielens
 ON_ERROR = 'CONTINUE'

SELECT* FROM genome_tags_raw LIMIT 5

 CREATE OR REPLACE TABLE genome_scores_raw(
                                 movieId INTEGER,
                                 tagId INTEGER,
                                 relevance FLOAT
                                
                                  
 )

 COPY INTO genome_scores_raw
 FROM '@netflixstage/genome-scores.csv'
 FILE_FORMAT = csv_movielens
 ON_ERROR = 'CONTINUE'

SELECT* FROM genome_tags_raw LIMIT 5

