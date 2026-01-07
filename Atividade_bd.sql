SELECT * FROM bd_bobbie_goods.artista;

insert into Artista(id, nome_artista, biografia)
values (1 , "Emmily", "Pintora") , (2, "Ana Clara", "Professora de Artes"), (3, "Amanda", "Estudante"), (4, "Julia", "Técniica"), (5, "Hallo", "Psicologa");

select*from artista;


insert into categorias(id, nome_categoria, descricao_categoria)
values ( 1, "cachorrinho", "Tem desenhos de gatinhos") , ( 2, "Papai Noel", "Tem desenho de Papai Noel"),  ( 3, "Páscoa", "Tem desenho da Páscoa"),  ( 4, "Girrafa", "Tem desenho de Girrafa") ,  ( 5, "Urinhos", "Tem desenho de Ursinhos") ;
select * from categorias;

insert into cliente(nome, email, telefone, data_cadastro)
values (1, "emmilydiar@gmail.com.br", "31 992287475" , "2025-06-22") , (2, "anaclra@gmail.com.br", "31 998151710" , "2025-09-17"),  (3, "amanda@gmail.com.br", "31 985134526" , "2025-04-17"), (4, "julia@gmail.com.br", "31 987012345" , "2025-10-20"), (5, "hallo@gmail.com.br", "31 9123456789" , "2024-09-17") ;
select * from cliente;

insert into Endereco(id, rua, numero, complemento, bairro, cidade, estado, cep, tipo_endereco, Cliente_id)
values (1,"Amazonas", 7, "n", "papagaio", "bh", "MG", "33115160",  "residenia", 1) , (2,"Africa", 22, "na", "Liberdade", "bh", "MG", "33115160",  "residenia", 2), (3,"Oceania", 317, "n", "Castelo", "bh", "MG", "33115160",  "apartamento", 3), (4,"Alemanha", 222, "na", "Pampulha", "bh", "MG", "33115160",  "residenia", 4), (5,"Burguega", 858, "n", "Palmital", "bh", "MG", "33115160",  "apartamento", 5);
select * from Endereco;


insert into Pedido(id, data_pedido, status_pedido, valor_total, id_endereco_entrega, Cliente_id, Endereco_id)
values (1, "2025-06-22", "Enviado", 25, 1, 1, 1),  (2,  "2025-09-17", "Entregue", 40, 2, 2, 2),  (3, "2025-04-17", "Enviado", 35, 3, 3, 3), (4, "2025-10-20", "Enviado", 55, 4, 4, 4), (5, "2024-09-17", "Entregue", 222, 5, 5, 5);
select * from Pedido;


insert into Item_Pedido(id, quantidade, preco_unitario_no_momento, Pedido_id, Produto_id)
values (1, 1, 25, 1, 1), (2, 1, 40, 2,2,2), (3,2, 15, 3,3), (4, 2, 27.5 , 4,4) , (5, 3, 74, 5,5);
select * from Item_Pedido;

