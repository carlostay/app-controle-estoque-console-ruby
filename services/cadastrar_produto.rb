require "colorize"

require_relative '../display/operacoes_de_tela'

def cadastrar_produto(produto)
  mensagem("Iniciando cadastro do produto..",
            cor_msg: :white,
            usar_limpar_tela: true,
            usar_timer: true,
            timer: 1)
  puts "Digite o nome do produto:".colorize(:blue)
  nome = gets.chomp
  limpar_tela

  puts "Digite a descrição do produto".colorize(:blue) + " (#{nome}):".colorize(:green)
  descricao = gets.chomp
  limpar_tela

  puts "Digite o preço do produto".colorize(:blue) + " (#{nome}):".colorize(:green)
  preco = gets.to_f
  limpar_tela

  puts "Digite a quantidade em estoque do produto".colorize(:blue) + " (#{nome}):".colorize(:green)
  quantidade_estoque = gets.to_i
  limpar_tela

  produto << {
    id: Time.now.to_i,
    nome: nome,
    descricao: descricao,
    preco: preco,
    quantidade: quantidade_estoque
  }

  mensagem("O produto #{nome} foi cadastrado com sucesso!", cor_msg: :green, timer: 1.5)

  return produto
end