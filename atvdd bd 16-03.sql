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
