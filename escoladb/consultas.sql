-- Active: 1778890116624@@127.0.0.1@3306@escoladb


use EscolaDB;

-- consultas do banco de dados - escola 

-- BÁSICAS

-- 1 Liste todos os alunos cadastrados.

select * from Alunos;

-- 2 Liste apenas os nomes dos alunos cadastrados

select nome 
as NomeAlunos
from Alunos;

-- 3. Exibir todos os cursos cadastrados 

select *
from Cursos;

-- 4. Mostre os alunos que moram em SP 

select nome 
from Alunos
where cidade = "São Paulo";

-- 5. Listar os alunos > 20 anos 

select nome 
as Maior20
from Alunos 
where idade > 20;

-- 6. Exibir os cursos com carga superior a 50 horas

select nome_curso 
as Maior50
from Cursos
where carga_horaria > 50;

-- 7. Mostre os alunos com idade entre 18 e 22 

select nome
from Alunos
where idade between 18 and 22;

-- 8. Liste os alunos da cidade de curitiba 

select nome 
from Alunos 
where cidade = "Curitiba";

-- 9. Exiba os alunos com idade menor que 21

select nome
from Alunos
where idade < 21;

-- 10. Listar matrículas cadastradas

select * from Matriculas;

-- INTERMEDIÁRIAS

-- 1. Mostre os alunos que possuem nota maior que 8

-- join 
select Alunos.id_aluno, Matriculas.nota 
from Alunos
join Matriculas on Matriculas.id_aluno = Alunos.id_aluno
where Matriculas.nota > 8;

-- 2. Liste os alunos que tiveram mais de 5 faltas

select Alunos.nome, Matriculas.faltas 
from Alunos
join Matriculas on Matriculas.id_aluno = Alunos.id_aluno
where Matriculas.faltas > 5;

-- 3. Exiba os cursos com carga horária igual a 80 horas 

select * from Cursos
where carga_horaria = 80;

-- 4. Mostre os alunos que não moram em SP

select * from Alunos 
where cidade != "São Paulo";

-- 5. Liste os alunos que o nome começa com a letra A

select * from Alunos 
where nome like "a%";

-- 6. Mostre os alunos que terminam com a letra A 

select * from Alunos
where nome like "%a";

-- 7. Liste os cursos cujo nome contenha a palavra dados 

select * from Cursos
where nome_curso like "%Dados%";

-- 8. Mostrar matriculas com notas de 7 a 9 

select * from Matriculas 
where nota between 7 and 9;

-- 9. Liste os alunos que possuem exatamente 20 anos 

select nome, idade
from Alunos 
where idade = 20;

-- 10. exiba os cursos com carga horaria <= a 60

select nome_curso, carga_horaria
from Cursos
where carga_horaria <= 60;

-- QUESTÕES COM GROUP BY

-- 1. Quantos alunos existem em cada cidade

select cidade, count(cidade)
from Alunos 
group by cidade;

-- 2. Média de idade por cidade

select cidade, avg(idade)
from Alunos  
group by cidade;

-- 3. Mostre a quantidade de matrículas por curso 

select count(id_matricula), Cursos.nome_curso  
from Matriculas
join Cursos on Matriculas.id_curso = Cursos.id_curso
group by nome_curso; 

-- 4. Media de notas por curso 

select avg(nota), Cursos.nome_curso  
from Matriculas
join Cursos on Matriculas.id_curso = Cursos.id_curso
group by nome_curso;

-- 5. Mostre o total de faltas agrupado por curso 

select sum(faltas), Cursos.nome_curso
as Total_Faltas
from Matriculas
join Cursos on Matriculas.id_curso = Cursos.id_curso
group by nome_curso;

-- 6. liste a maior nata de cada curso
select max(nota), Cursos.nome_curso
from Matriculas
join Cursos on Matriculas.id_curso = Cursos.id_curso
group by nome_curso;

-- 7. exiba a menor nota registrada de cada curso
select min(nota), Cursos.nome_curso
from Matriculas
join Cursos on Matriculas.id_curso = Cursos.id_curso
group by nome_curso;

-- 8. mostre a soma total das faltas por aluno

select sum(nota), Alunos.nome
from Matriculas
join Alunos on Matriculas.id_aluno = Alunos.id_aluno
group by nome;

-- 9. exiba a media das notas agrupadas por aluno

select avg(nota), Alunos.nome
from Matriculas
join Alunos on Matriculas.id_aluno = Alunos.id_aluno
group by nome;

-- 10. Mostre quantos alunos existem em cada faixa etária

select idade, count(id_aluno)
from Alunos
group by idade;

-- QUESTÕES AVANÇADAS

-- 1. liste cidades que possuem mais de 2 aluno

select cidade, count(id_aluno)
from Alunos
group by cidade
having count(id_aluno) > 2;

-- 2. exiba os cursos cuja média de notas seja maior qie 8

select avg(nota), Cursos.nome_curso
from Matriculas
join Cursos on Matriculas.id_curso = Cursos.id_curso
group by nome_curso
having avg(nota) > 8;

-- 3. Mostre os cursos que posuuem mais de dua matrículas

select count(id_matricula), Cursos.nome_curso
from Matriculas
join Cursos on Matriculas.id_curso = Cursos.id_curso
group by nome_curso
having count(id_matricula) > 2;

-- 4. liste os alunos cuja as faltas sejam maiores que 5

select sum(faltas), Alunos.nome
from Matriculas
join Alunos on Matriculas.id_aluno = Alunos.id_aluno
group by nome
having sum(faltas) > 5;

-- 5. exiba os cursos cuja menor nota seja 6

select min(nota), Alunos.nome
from Matriculas
join Alunos on Matriculas.id_aluno = Alunos.id_aluno
group by nome
having min(nota) > 6;

-- 6. Mostre os cursos ordenados pela carga horária 

select nome_curso, carga_horaria
from Cursos
order by carga_horaria desc;

-- 7. liste os alunos ordenados por idade decresente

select nome, idade
from Alunos
order by idade desc;

-- 8. exiba a media de notas por curso > para < 

select avg(nota), Cursos.nome_curso
from Matriculas
join Cursos on Matriculas.id_curso = Cursos.id_curso
group by nome_curso
order by avg(nota) desc;

-- 9. Mostre as cidades ordenadas pela quantidade de alunos 

select count(id_aluno), cidade
from Alunos
group by cidade
order by count(id_aluno) asc;

-- 10. liste os alunos com média de notas > 7 ordenados de maneira decrscete

select avg(nota), Alunos.nome
from Matriculas
join Alunos on Matriculas.id_aluno = Alunos.id_aluno
group by nome
having avg(nota) > 7
order by avg(nota) desc;