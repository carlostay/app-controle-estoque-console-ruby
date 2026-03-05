require 'colorize'
require 'terminal-table'

require_relative "../display/operacoes_de_tela"

def listar_produtos(produtos)
  limpar_tela

  puts "====== Lista de produtos ======".colorize(:yellow)
  table = Terminal::Table.new do |t|
    t.headings = ['ID', 'Nome', 'Descrição', 'Preço', 'Quantidade']
    produtos.each do |produto|
      t.add_row [produto[:id], produto[:nome], produto[:descricao], produto[:preco], produto[:quantidade] ]
    end
  end 

  puts table

  puts "Digite enter para continuar...".colorize(:yellow)
  gets
  limpar_tela
  
end
