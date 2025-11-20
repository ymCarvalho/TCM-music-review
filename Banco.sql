USE MASTER 
GO
IF EXISTS(SELECT name FROM SYSDATABASES WHERE name = 'PrjMusicReview')
	DROP DATABASE PrjMusicReview
go
CREATE DATABASE PrjMusicReview
go

USE PrjMusicReview
go
set dateformat DMY
go
CREATE TABLE tblMusica(
	id_musica int primary key not null,
	nome_musica varchar(25),
	artista varchar(20),
	img_musica varbinary(max),
	trecho varbinary(max)
)
CREATE INDEX XtblMusica on tblMusica(id_musica)
go 
CREATE TABLE tblGenero(
	id_genero int primary key not null,
	nome_genero varchar(50),
	descricao varchar(100),	
)
CREATE INDEX XtblGenero on tblGenero(id_genero)
go 
CREATE TABLE tblUsuario(
	id_usuario int primary key not null,
	nome_usuario varchar(10),
	senha_usuario varchar(15)
)
CREATE INDEX XtblUsuario on tblUsuario(id_usuario)
go 
CREATE TABLE tblResenha(
	id_resenha int primary key not null,
	descricao
	id_usuario int,
	id_musica int,

	FOREIGN KEY (id_musica) REFERENCES tblMusica(id_musica),
	FOREIGN KEY (id_usuario) REFERENCES tblUsuario(id_usuario)
)
CREATE INDEX XtblResenha on tblResenha(id_resenha)

go
Insert into tblMusica values
(1, 'Hypotheticals', 'Fran Vasilic')

/*
	id_musica int primary key not null,
	nome_musica varchar(25),
	artista varchar(20),
	img_musica varbinary(max),
	trecho varbinary(max)
*/
