#!/usr/bin/env ruby

# Carregar todos os arquivos necessários
require_relative 'state'
require_relative 'received'
require_relative 'in_transit'
require_relative 'delivered'
require_relative 'package'
require_relative 'maze'

class MenuPrincipal
  def initialize
    @running = true
  end

  def run
    while @running
      show_main_menu
      choice = get_user_choice
      handle_choice(choice)
    end
  end

  private

  def show_main_menu
    system('clear') || system('cls')
    puts "=" * 60
    puts "           🚀 PROJETOS RUBY - UNIPAR 🚀"
    puts "=" * 60
    puts
    puts "Escolha um projeto para executar:"
    puts
    puts "1. 📦 Sistema de Rastreamento de Pacotes (State Pattern)"
    puts "   - Demonstra o padrão State com transições de estado"
    puts "   - Simula o ciclo de vida de um pacote"
    puts
    puts "2. 🎮 Jogo de Labirinto"
    puts "   - Jogo interativo de navegação em labirinto"
    puts "   - Encontre a saída usando as teclas W/A/S/D"
    puts
    puts "3. 📋 Visualizar Labirinto (sem jogar)"
    puts "   - Mostra o layout do labirinto"
    puts
    puts "4. ❌ Sair"
    puts
    print "Digite sua escolha (1-4): "
  end

  def get_user_choice
    choice = gets.chomp.strip
    choice
  end

  def handle_choice(choice)
    case choice
    when '1'
      run_package_demo
    when '2'
      run_maze_game
    when '3'
      show_maze_layout
    when '4'
      exit_program
    else
      show_invalid_choice
    end
  end

  def run_package_demo
    system('clear') || system('cls')
    puts "=" * 60
    puts "    📦 SISTEMA DE RASTREAMENTO DE PACOTES"
    puts "=" * 60
    puts
    puts "Demonstrando o padrão State com transições de estado..."
    puts
    
    # Criar um novo pacote
    package = Package.new
    
    # Demonstrar o fluxo completo
    puts "1. Estado inicial:"
    package.track
    puts
    
    puts "2. Enviando pacote:"
    package.ship
    package.track
    puts
    
    puts "3. Entregando pacote:"
    package.deliver
    package.track
    puts
    
    puts "4. Tentando rastrear pacote já entregue:"
    package.track
    puts
    
    wait_for_user
  end

  def run_maze_game
    system('clear') || system('cls')
    puts "Iniciando o jogo de labirinto..."
    sleep(1)
    
    maze = Maze.new
    maze.play
    
    wait_for_user
  end

  def show_maze_layout
    system('clear') || system('cls')
    puts "=" * 60
    puts "        🗺️  LAYOUT DO LABIRINTO"
    puts "=" * 60
    puts
    
    maze = Maze.new
    maze.show_maze
    
    wait_for_user
  end

  def exit_program
    puts
    puts "👋 Obrigado por usar os projetos Ruby! Até logo!"
    @running = false
  end

  def show_invalid_choice
    puts
    puts "❌ Opção inválida! Por favor, escolha entre 1-4."
    sleep(2)
  end

  def wait_for_user
    puts
    print "Pressione ENTER para voltar ao menu principal..."
    gets
  end
end

# Executar o menu principal
if __FILE__ == $0
  menu = MenuPrincipal.new
  menu.run
end