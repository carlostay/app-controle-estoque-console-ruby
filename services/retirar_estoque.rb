require "colorize"

require_relative "../display/operacoes_de_tela"
require_relative "../services/listar_produtos"

def retirar_estoque(produtos)
  limpar_tela

  puts "====== Escolha um dos produtos abaixo ======".colorize(:yellow)

  table = Terminal::Table.new do |t|
    t.headings = ['ID', 'Nome', 'Quantidade']
    produtos.each do |produto|
      t.add_row [produto[:id], produto[:nome], produto[:quantidade] ]
    end
  end 
  puts table

  puts "Digite o ID do produto".colorize(:blue)
  id = gets.to_i

  produto = produtos.find{ |p| p[:id] == id }
  unless produto
    mensagem("Não existe nenhum produto com o ID #{id}", cor_msg: :red, timer: 3)
    mensagem("Deseja digitar o número novamente? (s/n)", cor_msg: :yellow)
    opcao = gets.chomp.downcase

    if opcao == "s" || opcao == "sim"
      retirar_estoque(produtos)
    end

    limpar_tela

    return
  end

  limpar_tela
  puts "Digite a quantidade que deseja retirar do estoque do produto #{produto[:nome]}".colorize(:blue)
  puts "(atualmente há #{produto[:quantidade]} no estoque)".colorize(:blue)
  quantidade_retirada = gets.to_i
  produto[:quantidade] -= quantidade_retirada

  mensagem("Retirada realizada com sucesso", cor_msg: :green, timer: 3)
  limpar_tela

  listar_produtos(produtos)
end