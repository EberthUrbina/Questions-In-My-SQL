-- Pregunta 1
-- Question 1
-- ¿Quien es el actor o actriz que ha participado en la mayor cantidad de series?
-- who is the actor or actress who has participated in the most series?
select a.actor_id,a.nombre, count(ac.serie_id) as numero_de_series
from actuaciones ac
join actores a
on a.actor_id = ac.actor_id
group by a.actor_id
order by numero_de_series desc
limit 1;

-- Pregunta 2
-- Question 2
-- ¿Cual es la serie con mejor rating promedio segun imdb?
-- what is the serie is the best average acording imdb?
select e.serie_id, avg(e.rating_imdb) promedio, s.titulo
from episodios e
join series s
on e.serie_id = s.serie_id
group by e.serie_id
order by promedio desc
limit 1;

-- Pregunta 3
-- Question 3
-- ¿Cual es el episodio con la duración más larga?
-- what is the episode with the longest duration?
select e.serie_id, s.titulo, e.titulo, e.duracion 
from episodios e
join series s
on e.serie_id = s.serie_id
order by duracion desc
limit 1;