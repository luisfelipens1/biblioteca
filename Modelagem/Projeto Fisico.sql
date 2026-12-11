CREATE TABLE Autor (
Id int auto_increment PRIMARY KEY,
Nome Varchar(255) not null,
Data_Nascimento Date not null,
CPF Char(11) not null
);

CREATE TABLE Categoria (
Id int auto_increment PRIMARY KEY,
Descricao Varchar(100) not null
);

CREATE TABLE Livro (
Id int auto_increment PRIMARY KEY,
Id_Categoria int not null,
Titulo Varchar(255) not null,
Editora Varchar(150) not null,
Ano Year not null,
Isbn Varchar(100) not null,
FOREIGN KEY(Id_Categoria) REFERENCES Categoria (Id)
);

CREATE TABLE Aluno (
Id int auto_increment PRIMARY KEY,
Nome Varchar(150),
RA int,
Curso Varchar(150)
);

CREATE TABLE Usuario (
Id int auto_increment PRIMARY KEY,
Nome Varchar(150),
Email Varchar(150),
Senha Varchar(100)
);

CREATE TABLE Livro_Autor_Assoc (
Id_Livro int not null,
Id_Autor int not null,
FOREIGN KEY(Id_Livro) REFERENCES Livro(Id),
FOREIGN KEY(Id_Autor) REFERENCES Autor(Id),
PRIMARY KEY(Id_Livro, Id_Autor)
);

CREATE TABLE Emprestimo (
Id int auto_increment PRIMARY KEY,
Data_Emprestimo Date Default CURRENT_TIMESTAMP,
Data_Devolucao Date,
Id_Usuario int not null,
Id_Aluno int not null,
Id_Livro int not null,
FOREIGN KEY(Id_Usuario) REFERENCES Usuario (Id),
FOREIGN KEY(Id_Aluno) REFERENCES Aluno (Id),
FOREIGN KEY(Id_Livro) REFERENCES Livro (Id)
);