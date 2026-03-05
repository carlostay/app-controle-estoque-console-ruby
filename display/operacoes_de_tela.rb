require 'colorize'

def mensagem(msg, cor_msg: :white, usar_limpar_tela: true, usar_timer: true, timer: 5)
  limpar_tela if usar_limpar_tela

  puts msg.colorize(cor_msg)
  sleep(timer) if usar_timer

  limpar_tela if usar_limpar_tela
end

def limpar_tela
  if Gem.win_platform?
    system("cls")
  else
    system("clear")
  end
end