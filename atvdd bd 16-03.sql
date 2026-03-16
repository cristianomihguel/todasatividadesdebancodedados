create database escola;
use escola;

create table aluno(
  id_aluno int not null auto_increment primary key,
  nome varchar(45) not null,
  data_nascimento date not null,
  cpf int not null,
  telefone int(11) not null,
  email varchar(45) not null
);

create table responsavel(
  id_responsavel int not null auto_increment primary key,
  nome varchar(100) not null,
  cpf int not null unique,
  telefone int not null unique,
  email varchar(45) not null unique
);

create table curso(
  id_curso int not null auto_increment primary key,
  nome_curso varchar(50) not null,
  nivel varchar(15) not null,
  carga_horaria int not null
);

create table turma(
  id_turma int not null auto_increment primary key,
  nome_turma varchar(50) not null,
  ano_letivo int,
  turno varchar(20) not null,
  id_curso int not null,
  constraint fk_curso_turma foreign key(id_curso)
  references curso(id_curso)
);

create table disciplina(
  id_discilplia int not null primary key auto_increment,
  nome_disciplina varchar(100) not null,
  carga_horaria numeric(5,2),
  id_curso int not null,
  constraint fk_curso_disciplina foreign key(id_curso)
  references curso(id_curso)
);

create table professor(
  id_professor int auto_increment primary key not null,
  nome varchar(100) not null,
  cpf int not null,
  telefone int not null unique,
  email varchar(100) not null unique,
  especialidade varchar(100)
);

create table matricula(
  id_matricula int not null auto_increment primary key,
  data_matricula date not null,
  status varchar(20) not null,
  id_aluno int not null,
  id_turma int not null,
  constraint fk_turma_matricula foreign key(id_turma)
  references turma(id_turma),
  constraint fk_aluno_matricula foreign key(id_aluno)
  references aluno(id_aluno)
);

alter table aluno
add endereco varchar(200);

alter table turma
add sala varchar(10);

alter table professor
modify telefone varchar(20);

alter table aluno
add email_institucional varchar(100);

alter table responsavel
drop column email;

-- Parte 3
insert into aluno (nome, data_nascimento, cpf, telefone, email)
values ('João Silva','2005-08-15','123.456.789-00','99999-9999','joao@email.com');

insert into curso (nome_curso, nivel, carga_horaria)
values ('Informática','Técnico',1200);

insert into turma (nome_turma, ano_letivo, turno, id_curso)
values ('INFO2026',2026,'Noturno',1);

insert into disciplina (nome_disciplina, carga_horaria, id_curso)
values ('Banco de Dados',80,1);

insert into professor (nome, cpf, telefone, email, especialidade)
values ('Carlos Souza','98765432100','98888-8888','carlos@email.com','Banco de Dados');

insert into matricula (data_matricula, status, id_aluno, id_turma)
values ('2026-02-10','Ativa',1,1);

-- Parte 4
update aluno set telefone = '97777-7777'
where id_aluno = 1;

update curso set nome_curso = 'Técnico em Informática'
where id_curso = 1;

update matricula set status = 'Trancada'
where id_matricula = 1;

update turma set turno = 'Vespertino'
where id_turma = 1;

-- Parte 5
delete from aluno
where id_aluno = 5;

delete from disciplina
where id_disciplina = 1;

delete from matricula
where status = 'Cancelada';

delete from professor
where id_professor = 3;
