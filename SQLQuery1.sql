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
	id_musica int primary key identity not null,
	nome_musica varchar(25),
	artista varchar(20),
	/*dataPublicacao date,*/
	/*falta techo da musica*/
)

CREATE INDEX XtblMusica on tblMusica(id_musica)
go 
CREATE TABLE tblUsuario(
	id_usuario int primary key identity not null,
	nome_usuario varchar(10),
	senha_usuario varchar(15)
)
CREATE INDEX XtblUsuario on tblUsuario(id_usuario)
go 
CREATE TABLE tblResenha(
	id_resenha int primary key identity not null,
	descricao varchar(80),
	id_usuario int,
	id_musica int,

	FOREIGN KEY (id_musica) REFERENCES tblMusica(id_musica),
	FOREIGN KEY (id_usuario) REFERENCES tblUsuario(id_usuario)
)
CREATE INDEX XtblResenha on tblResenha(id_resenha)


Insert tblMusica (nome_musica, artista) values
	('Hypotheticals', 'Fran Vasilic'),
	('In the End', 'Linkin Park'),
	('Blind','Korn'),
	('Lonely Day', 'SOAD'),
	('Salvatore','Lana del Rey'),
	('Everlong', 'Foo Fighters'),
	('Stab', 'Mortician'),
	('Anti Herói', 'Link do Zap'),
	('Sufocado', 'Tonelada'),
	('Escanio','Matanza'),
	('44', 'Mc Luanna')

select * from tblMusica



/*ajustar inserts */


/*
	id_musica int primary key not null,
	nome_musica varchar(25),
	artista varchar(20),
	img_musica varbinary(max),
	trecho varbinary(max)
*/





/*
create table contatos
(
	id int primary key identity,
	nome varchar(80),
	fone varchar(20)
)
insert into contatos values('ETESP','111')
insert into contatos values('Aluno2','222')
insert into contatos values('Aluno3','333')

select * from contatos
*/
