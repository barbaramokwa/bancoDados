-- Active: 1778890116624@@127.0.0.1@3306@escoladb

-- atividades de subconsultas

use EscolaDB;

-- QUESTÕES BÁSICAS - SUBQUERY COM FILTRO

-- 1. liste os alunos que possuem a maior idade cadastrada

select * from Alunos
where idade = (
    select max(idade)
    from Alunos);

-- 2. exiba os alunos que possuem idade menor que a média de idades

select * from Alunos
where idade < (
    select avg(idade)
    from Alunos
);

-- 3. Mostre os cursos que possuem a maior carga_horaria 

select * from Cursos
where carga_horaria = (
    select max(carga_horaria)
    from Cursos
);

-- 4. liste os alunos que possuem a nota igual a maior nota registrada 

select Alunos.*, Matriculas.nota
from Matriculas
join Alunos on Matriculas.id_aluno = Alunos.id_aluno
where Matriculas.nota = (
    select max(Matriculas.nota)
    from Matriculas
);

-- 5. exiba os alunos que possuem nota menor que a média
select Alunos.*, Matriculas.nota
from Matriculas 
join Alunos on Matriculas.id_aluno = Alunos.id_aluno
where nota < (
    select avg(nota)
    from Matriculas
);

-- 6. mostre os cursos cuja carga horária seja maior que a média de cargas horárias

select * from Cursos
where carga_horaria > (
    select avg(carga_horaria)
    from Cursos
);

-- 7. liste os alunos q possuem exatamente a menor idade cadastrada

select * from Alunos
where idade = (
    select min(idade)
    from Alunos
);

-- 8. exiba as mstriculas cuja quantidade de faltas seja maior que a média

select * from Matriculas
where faltas > (
    select avg(faltas)
    from Matriculas
);

-- 9. mostre os cursos que possuem carga diferente da maior carga horaria 

select * from Cursos
where carga_horaria != (
    select max(carga_horaria)
    from Cursos
);

-- 10. liste os alunos que possuem nota igual a menor nota registrada

select Alunos.*, Matriculas.nota
from Matriculas
join Alunos on Matriculas.id_aluno = Alunos.id_aluno
where nota = (
    select min(nota)
    from Matriculas
);

-- CONSULTAS SUBQUERIES COM IN 

-- 1. liste os nomes dos alunos que possuem matricula cadastrada

select Alunos.nome as nomes from Alunos 
where Alunos.id_aluno in (
    select Matriculas.id_aluno
    from Matriculas
);

-- 2. exiba os cursos que possuem alunos matriculados

select * from Cursos
where Cursos.id_curso in (
    select Matriculas.id_curso
    from Matriculas
);

-- 3. mostre os alunos que estão matrículados no curso Python

select Alunos.nome as nomes from Alunos
where Alunos.id_aluno in (
    select Matriculas.id_aluno
    from Matriculas
    join Cursos on Matriculas.id_curso = Cursos.id_curso
    and Cursos.nome_curso = "Python"
);

-- 4. liste os alunos matriculados em cursos com carga horária maior que 60

select Alunos.nome as nomes from Alunos
where Alunos.id_aluno in (
    select Matriculas.id_aluno
    from Matriculas
    join Cursos on Matriculas.id_curso = Cursos.id_curso
    and Cursos.carga_horaria > 60
);

-- 5. exiba os cursos nos quais existem alunos com nota > 8

select *from Cursos
where Cursos.id_curso in (
    select Matriculas.id_curso
    from Matriculas
    join Cursos on Matriculas.id_curso = Cursos.id_curso
    and nota > 8
);

-- 6. mostre os alunos que possuem mais de uma matricula

select id_aluno, id_matricula
from Matriculas
where id_aluno in(
    select id_aluno
    from Matriculas
    group by id_aluno
    having count(*) > 1
);

-- 7. Liste cursos que não possuem matriculas cadastradas

select * from Cursos
where Cursos.id_curso not in (
    select Matriculas.id_curso
    from Matriculas
    join Cursos on Matriculas.id_curso = Cursos.id_curso
);


-- 8 exiba os alunos que possuem faltas > 5 em alguma matricula

select * from Alunos
where id_aluno in(
    select id_aluno
    from Matriculas
    where faltas > 5
);

-- 9. Mostre os cursos frequentados por alunos da cidade curibita

select * from Cursos
where id_curso in (
    select id_curso
    from Matriculas
    where id_aluno in (
        select id_aluno
        from Alunos
        where cidade = "Curitiba"
    )
);

-- 10. liste os alunos cadastrados no curso com maior carga horaria
SELECT * FROM Alunos
WHERE id_aluno IN (
    -- 2. Seleciona os alunos matriculados nesses cursos específicos
    SELECT id_aluno 
    FROM Matriculas 
    WHERE id_curso IN (
        -- 1. Seleciona os cursos que têm a carga horária máxima
        SELECT id_curso 
        FROM Cursos 
        WHERE carga_horaria = (SELECT MAX(carga_horaria) FROM Cursos)
    )
);