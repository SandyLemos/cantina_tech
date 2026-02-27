# Limpando o banco para evitar duplicatas ao rodar o comando várias vezes
Venda.destroy_all
Produto.destroy_all
Cliente.destroy_all
Funcionario.destroy_all

puts "Cadastrando produtos..."
p1 = Produto.create!(nome: "Coxinha", preco: 5.00, tipo_lanche: "Salgado")
p2 = Produto.create!(nome: "Misto Quente", preco: 6.50, tipo_lanche: "Salgado")
p3 = Produto.create!(nome: "Suco de Laranja", preco: 4.00, tipo_lanche: "Bebida")
p4 = Produto.create!(nome: "Refrigerante Lata", preco: 5.50, tipo_lanche: "Bebida")
p5 = Produto.create!(nome: "Pão de Queijo", preco: 3.50, tipo_lanche: "Salgado")


puts "Cadastrando clientes..."
c1 = Cliente.create!(nome: "Alessandra Lemos", tipo_cliente: "Aluno", matricula: "AL001")
c2 = Cliente.create!(nome: "Társio Santos", tipo_cliente: "Professor", matricula: "PR001")
c3 = Cliente.create!(nome: "João Silva", tipo_cliente: "Aluno", matricula: "AL002")
c4 = Cliente.create!(nome: "Maria Oliveira", tipo_cliente: "Servidor", matricula: "SE001")
c5 = Cliente.create!(nome: "Pedro Souza", tipo_cliente: "Aluno", matricula: "AL003")


puts "Cadastrando funcionários..."
f1 = Funcionario.create!(nome: "Roberto Atendente", cargo: "Caixa")
f2 = Funcionario.create!(nome: "Luciana Vendas", cargo: "Atendente de Balcão")
f3 = Funcionario.create!(nome: "Marcos Silva", cargo: "Gerente")
f4 = Funcionario.create!(nome: "Patrícia Lima", cargo: "Atendente")
f5 = Funcionario.create!(nome: "Diego Rocha", cargo: "Caixa")


puts "Registrando vendas..."
Venda.create!(data_hora: DateTime.now, quantidade: 2, produto: p1, cliente: c1, funcionario: f1)
Venda.create!(data_hora: DateTime.now, quantidade: 1, produto: p3, cliente: c2, funcionario: f2)
Venda.create!(data_hora: DateTime.now, quantidade: 3, produto: p5, cliente: c3, funcionario: f1)
Venda.create!(data_hora: DateTime.now, quantidade: 1, produto: p2, cliente: c4, funcionario: f4)
Venda.create!(data_hora: DateTime.now, quantidade: 2, produto: p6, cliente: c5, funcionario: f5)


puts "Sucesso! O banco da Cantina Tech 3.0 está pronto."