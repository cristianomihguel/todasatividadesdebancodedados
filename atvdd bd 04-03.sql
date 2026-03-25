create database 0403;
use 0403;

create table status(
  cod_status int(11) not null primary key auto_increment,
  descricao varchar(40) not null
);

create table tipo_pagto(
  cod_tipo_pagto int(11) not null primary key auto_increment,
  nome_tipo_pagto varchar(20),
  ativo bit(1)
);

create table cliente(
  cod_cliente int(11) not null primary key auto_increment,
  nome_cliente varchar(50) not null,
  cpf int(11) not null,
  data_nascimento date
);
  
create table endereco_cobranca(
  cod_endereco_cobranca int(11) not null primary key auto_increment,
  cod_cliente int(11),
  nome_rua varchar(50) not null,
  numero int(4),
  complemento varchar(50),
  constraint fk_cobranca_cliente foreign key (cod_cliente)
  references cliente (cod_cliente)
);

create table endereco_entrega(
  cod_endereco_entrega int(11) not null primary key auto_increment,
  cod_cliente int(11),
  nome_rua varchar(50) not null,
  numero int(4),
  complemento varchar(50),
  constraint fk_entrega_cliente foreign key (cod_cliente)
  references cliente (cod_cliente)
);

create table pedido(
  cod_pedido int(11) not null primary key auto_increment,
  cod_cliente int(11) not null,
  cod_tipo_pagto int(11) not null,
  valor_total double(9,2),
  cod_endereco_cobranca int(11),
  cod_endereco_entrega int(11),
  cod_status int(11),
  data_status timestamp,
  constraint fk_pedido_cliente foreign key (cod_cliente)
  references cliente (cod_cliente),
  constraint fk_pedido_cobranca foreign key (cod_endereco_cobranca)
  references enderaco_cobranca (cod_endereco_cobranca),
  constraint fk_pedido_entrega foreign key (cod_endereco_entrega)
  references endereco_entrega (cod_endereco_entrega),
  constraint fk_pedido_tipopagto foreign key (cod_tipo_pagto)
  references tipo_pagto (cod_tipo_pagto),
  constraint fk_pedido_status foreign key (cod_status)
  references status (cod_status)
);

create table tracking(
  cod_tracking int(11) int not null primary key auto_increment,
  cod_pedido int(11),
  cod_status int(11),
  descricao varchar(50),
  data_status timestamp,
  geo_lat varchar(14),
  geo_long varchar(14)
);
