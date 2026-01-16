-- CRIANDO O BANCO DE DADOS
create database biblioteca_telos;

-- SELECIONANDO O BANCO DE DADOS

use biblioteca_telos;

-- CRIANDO A TABELA BOOKS

create table books(
	booK_id int not null auto_increment primary key,
    title varchar (255) not null,
    author varchar (255) not null,
    genre varchar (255) not null,
    published_year datetime not null,
    summary text (100),
    created_at timestamp default current_timestamp,
    updated_at timestamp default current_timestamp
);

-- CRIANDO A TABELA USERS

create table users (
	 user_id int not null auto_increment primary key,
    `name`varchar (50) not null,
     email varchar (200) unique not null,
     sex enum ('M', 'F'),
     nationalidade varchar (30) default 'Brasil',
     created_at timestamp default current_timestamp,
     updated_at timestamp default current_timestamp,
     bith date
    
);

-- CRIANDO A TABELA LOANS

create table loans (
	loan_id int not null auto_increment primary key,
    book_id int,
    user_id int,
    loan_date timestamp,
    return_date date,
    constraint fk_books 
    foreign key (book_id) 
    references books(book_id)
    on update restrict on delete cascade,
    constraint fk_users
    foreign key (user_id)
    references users(user_id)
    on update restrict on delete cascade
    
);


-- POVOAMENTO DAS TABELAS 

select * from books;
insert into books (title, author, genre, published_year, summary) values
-- LITERATURA BRASILEIRA   
('Dom Casmurro', 'Machado de Assis', 'Romance', '1899-01-01', 'A dúvida de Bento Santiago sobre a fidelidade de Capitu.'),
('Grande Sertão: Veredas', 'João Guimarães Rosa', 'Ficção', '1956-01-01', 'As lutas e reflexões do jagunço Riobaldo no sertão mineiro.'),
('O Cortiço', 'Aluísio Azevedo', 'Naturalismo', '1890-01-01', 'A vida coletiva em uma habitação precária do Rio de Janeiro.'),
('Capitães da Areia', 'Jorge Amado', 'Modernismo', '1937-01-01', 'A vida de um grupo de menores abandonados em Salvador.'),
('A Hora da Estrela', 'Clarice Lispector', 'Romance', '1977-01-01', 'A vida miserável e a morte trágica da nordestina Macabéa.'),

-- TECNOLOGIA
('Código Limpo', 'Robert C. Martin', 'Programação', '2008-01-01', 'Guia prático para escrever código de fácil manutenção.'),
('O Algoritmo Mestre', 'Pedro Domingos', 'Inteligência Artificial', '2015-01-01', 'A busca pelo algoritmo definitivo de aprendizado de máquina.'),
('Arquitetura Limpa', 'Robert C. Martin', 'Engenharia de Software', '2017-01-01', 'Princípios de estrutura de software para escalabilidade.'),
('Sapiens: Uma Breve História da Humanidade', 'Yuval Noah Harari', 'Antropologia/Tecnologia', '2011-01-01', 'Como a tecnologia e a cultura moldaram a nossa espécie.'),
('A Quarta Revolução Industrial', 'Klaus Schwab', 'Economia/Tecnologia', '2016-01-01', 'Os impactos das novas tecnologias na sociedade e economia.'),

--  OBRAS QUE RESULTARAM EM FILMES
('O Senhor dos Anéis: A Sociedade do Anel', 'J.R.R. Tolkien', 'Fantasia', '1954-01-01', 'A jornada para destruir o Um Anel e derrotar Sauron.'),
('Duna', 'Frank Herbert', 'Ficção Científica', '1965-01-01', 'Lutas políticas e místicas em um planeta desértico por especiaria.'),
('O Iluminado', 'Stephen King', 'Terror', '1977-01-01', 'Um escritor se torna zelador de um hotel isolado e enlouquece.'),
('Jurassic Park', 'Michael Crichton', 'Ficção Científica', '1990-01-01', 'Cientistas recriam dinossauros em um parque que sai do controle.'),
('Blade Runner (Do Androids Dream of Electric Sheep?)', 'Philip K. Dick', 'Cyberpunk', '1968-01-01', 'Um caçador de recompensas persegue replicantes em uma Terra distópica.');

-- POVOAMENTO DA TABELA USERS 

insert into users (`name`, email, sex, nationalidade, birth) VALUES
-- 3 Pessoas de países diferentes do Brasil
('John Smith', 'john.smith@email.com', 'M', 'Estados Unidos', '1990-05-15'),
('Elena Rodriguez', 'elena.rod@email.com', 'F', 'Argentina', '1995-10-20'),
('Hiroshi Tanaka', 'tanaka.hiro@email.com', 'M', 'Japão', '1988-03-12'),
('Ana Silva', 'ana.silva@email.com', 'F', DEFAULT, '1992-07-08'),
('Beatriz Oliveira', 'bea.oliveira@email.com', 'F', DEFAULT, '2000-12-01'),
('Ricardo Santos', 'ricardo.santos@email.com', 'M', DEFAULT, '1985-11-30'),
('Fernanda Costa', 'fer.costa@email.com', 'F', DEFAULT, '1998-01-25');

select * from users;

-- POVOAMENTO DA TABELA LOANS insert into    values

INSERT INTO loans (book_id, user_id, loan_date, return_date) VALUES

-- 8 Empréstimos Finalizados
(1, 1, '2023-10-01 10:00:00', '2023-10-15'),
(6, 2, '2023-10-05 14:30:00', '2023-10-20'),
(11, 4, '2023-11-01 09:15:00', '2023-11-10'),
(2, 5, '2023-11-05 16:00:00', '2023-11-12'),
(7, 6, '2023-11-10 11:45:00', '2023-11-25'),
(12, 7, '2023-12-01 08:20:00', '2023-12-15'),
(3, 3, '2023-12-05 13:00:00', '2023-12-20'),
(8, 1, '2023-12-10 15:30:00', '2023-12-22'),

-- 4 Empréstimos Em Aberto (Sem data de retorno)
(4, 4, '2024-01-02 10:00:00', NULL),
(9, 5, '2024-01-03 11:30:00', NULL),
(14, 2, '2024-01-05 14:00:00', NULL),
(15, 7, '2024-01-07 16:45:00', NULL);

select * from loans;

--                  FUNCIONALIDADES REQUERIDAS  

-- GERENCIAMENTO DE LIVROS: 

	select * 
	from books;
    
-- ● ADICIONAR NOVOS LIVROS AO CATÁLOGO. 

insert into books (title, author, genre, published_year, summary) values
('Use a Cabeça! Python', 'Paul Barry', 'Computação e Informática', '2018-01-01','Se você estiver procurando uma introdução ao Python, este será o lugar para iniciar');

-- ● ATUALIZAR INFORMAÇÕES DE LIVRO EXISTENTE. 

	update books 
	set title ='Duna 01 ' 
	where book_id=12;

-- ● EXCRUIR LIVROS DO CATÁLOGO Excluir. 

	delete 
	from books 
	where booK_id=17;

-- ● BUSCAR LIVROS NO CATÁLOGO POR TÍTULO, AUTOR, GÊNERO, ETC. 

	select * 
	from books 
	where genre= 'romance';
    
	select * 
	from books 
	where published_year= '2017-01-01';
    
    
    --                 GERENCIAMENTO DE USUÁRIOS: 
    
		select * 
		from users;
        
-- ● ADICIONAR NOVOS USUÁRIOS. 

 insert into users (`name`, email, sex, nationalidade, birth)  values 
('Julia Perez', 'julia.perez@email.com', 'F', 'Espanha', '2010-05-15');

insert into users (`name`, email, sex, nationalidade, birth)  values 
('Anna Julia', 'anna.julia@email.com', 'F', DEFAULT, '2015-07-15');

-- ● ATUALIZAR INFORMAÇÕS DE USUÁRIO EXISTENTE. 

	update users 
	set `name` ='Ana Julia' , 
		email= 'ana.julia@email.com'
	where user_id=15;
    
    update users 
	set `name` ='Maria Julia' ,
		email= 'maria.julia@email.com'
	where user_id=16;
    
-- ● EXCLUIR USUÁRIOS. 

	delete 
	from users 
	where user_id=16;
    
-- ● BUSCAR USUÁRIOS POR NOME, EMAIL, ETC.

	select * 
	from users 
	where sex= 'M';
    
	select * 
	from users 
	where nationalidade= 'Brasil' AND  sex='F';
    
select Users.name 
from Users 
where (SELECT COUNT(*) 
from Loans 
where Loans.user_id = Users.user_id) >= 2; 


-- GERENCIAR EMPRÉSTIMO DE LIVROS

select * 
from loans;

-- ● Registrar empréstimos de livros.
 
INSERT INTO loans (book_id, user_id, loan_date, return_date) VALUES
(5, 7, '2023-11-01 10:00:00', null); 

-- ● Registrar devoluções de livros. 

update loans set return_date = current_date() where loan_id = 13;

-- ● Verificar a disponibilidade de um livro antes de realizar um empréstimo. 
DELIMITER //

create procedure `tentar_emprestar_livro`(
    IN p_book_id INT,
    IN p_user_id INT
)
begin
    declare livro_emprestado int default 0;

    -- 1. Verificar se o livro já possui um empréstimo ativo (return_date IS NULL)
    select COUNT(*)
    into livro_emprestado
    from loans
    where book_id = p_book_id AND return_date IS NULL;

    -- 2. Lógica Condicional: Se o livro_emprestado for 0, insere o novo empréstimo.
    if livro_emprestado = 0 THEN
        insert into loans (book_id, user_id, loan_date, return_date)
        values (p_book_id, p_user_id, current_timestamp, NULL);
        
        -- Mensagem de sucesso 
        select 'Empréstimo realizado com sucesso.' as status;
    else
        -- Mensagem de erro 
        -- Signal sqlstate '45000' é um código de erro genérico para erros de usuário.
        signal sqlstate '45000' 
        set message_text = 'Erro: O livro especificado já está emprestado e ainda não foi devolvido.';
    end if ;
end //

DELIMITER ;

-- Exemplo de uso: Tentar emprestar o livro com BOOK_ID = 13 para o USER_ID = 7
call tentar_emprestar_livro(13,7);


-- RELATÓRIOS:

-- ● Gerar relatórios de livros emprestados e devolvidos. 

select books.title as Título,users.name as Nome_Usuário,loans.loan_date as Emprestimo_Data, loans.return_date as Devolução_Data
from loans
join books on loans.book_id = books.booK_id
join users on loans.user_id = users.user_id
where loans.return_date is not null;

-- ● Gerar relatórios de livros atualmente emprestados. 

select  loans.loan_id as loans ,Books.title, Users.name, Loans.loan_date 
from Loans 
join Books ON Loans.book_id = Books.book_id 
join Users ON Loans.user_id = Users.user_id 
where Loans.return_date IS NULL; 

-- ● GERAR RELATÓRIOS DE USUÁRIO COM MAIS EMPRÉSTIMOS


select u.name AS nome_do_usuario,
		COUNT(l.loan_id) AS total_de_emprestimos
from	
	users u
join
    loans l on u.user_id = l.user_id
group by
    u.user_id, u.name
order by
    total_de_emprestimos desc;




