require "colorize"

require_relative "operacoes_de_tela"
require_relative "../services/cadastrar_produto"
require_relative "../services/listar_produtos"
require_relative "../services/retirar_estoque"

def iniciar_menu(produtos = [])
    loop do
      puts "======== Escolha uma das opções abaixo: ========".colorize(:yellow)
      puts "1 - Cadastro de produtos".colorize(:blue)
      puts "2 - Lista de produtos".colorize(:blue)
      puts "3 - Retirada de estoque".colorize(:blue)
      puts "4 - Sair".colorize(:blue)

      opcao = gets.to_i

      case opcao
      when 1
        cadastrar_produto(produtos)
      when 2
        listar_produtos(produtos)
      when 3
        retirar_estoque(produtos)
      when 4
        limpar_tela
        exit
      else
        mensagem("Opção inválida")
      end
    end
end



