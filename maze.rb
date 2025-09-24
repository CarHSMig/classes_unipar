#!/usr/bin/env ruby
require 'io/console'

class Maze
  WALL = '#'
  PATH = ' '
  PLAYER = 'P'
  ENTRANCE = 'E'
  EXIT = 'S'
  VISITED = '.'
  
  DIRECTIONS = {
    'w' => { name: 'Norte', row: -1, col: 0 },
    's' => { name: 'Sul', row: 1, col: 0 },
    'd' => { name: 'Leste', row: 0, col: 1 },
    'a' => { name: 'Oeste', row: 0, col: -1 }
  }

  def initialize
    @maze = [
      ['#', '#', '#', '#', '#', '#', '#', '#', '#', '#', '#', '#', '#', '#', '#'],
      ['#', 'E', ' ', ' ', '#', ' ', ' ', ' ', '#', ' ', ' ', ' ', '#', ' ', '#'],
      ['#', ' ', '#', ' ', '#', ' ', '#', ' ', '#', ' ', '#', ' ', '#', ' ', '#'],
      ['#', ' ', '#', ' ', ' ', ' ', '#', ' ', ' ', ' ', '#', ' ', ' ', ' ', '#'],
      ['#', ' ', '#', '#', '#', '#', '#', '#', '#', ' ', '#', '#', '#', ' ', '#'],
      ['#', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', '#'],
      ['#', '#', '#', '#', '#', ' ', '#', '#', '#', '#', '#', '#', '#', ' ', '#'],
      ['#', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', '#'],
      ['#', ' ', '#', '#', '#', '#', '#', ' ', '#', '#', '#', '#', '#', ' ', '#'],
      ['#', ' ', ' ', ' ', ' ', ' ', ' ', ' ', '#', ' ', ' ', ' ', ' ', ' ', '#'],
      ['#', '#', '#', '#', '#', '#', '#', ' ', '#', ' ', '#', '#', '#', '#', '#'],
      ['#', ' ', ' ', ' ', ' ', ' ', ' ', ' ', '#', ' ', ' ', ' ', ' ', ' ', '#'],
      ['#', ' ', '#', '#', '#', '#', '#', '#', '#', '#', '#', '#', '#', ' ', '#'],
      ['#', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', 'S', '#'],
      ['#', '#', '#', '#', '#', '#', '#', '#', '#', '#', '#', '#', '#', '#', '#']
    ]
    
    @player_row = 1
    @player_col = 1
    @entrance_row = 1
    @entrance_col = 1
    @exit_row = 13
    @exit_col = 13
    @moves = 0
    @game_won = false
  end

  def play
    puts "=== LABIRINTO DE TERMINAL ==="
    puts "Encontre a saída (S) partindo da entrada (E)!"
    puts "Use as teclas: N (Norte), S (Sul), E (Leste), W (Oeste)"
    puts "Digite 'q' para sair do jogo"
    puts "Digite 'help' para ver os comandos"
    puts "-" * 50
    
    display_maze
    @start_time = Time.now
    loop do
      print "\nDigite seu movimento (N/S/E/W): "
      input = STDIN.getch.downcase
      
      case input
      when 'q'
        puts "Saindo do jogo. Até logo!"
        break
      when 'help'
        show_help
        next
      when *DIRECTIONS.keys
        move_player(input)
        display_maze
        
        if @game_won
          puts "\n🎉 PARABÉNS! Você encontrou a saída!"
          puts "Você completou o labirinto em #{@moves} movimentos!"
          puts "Tempo de jogo: #{Time.now - @start_time} segundos"
          break
        end
      else
        puts "Comando inválido! Use N/S/E/W ou digite 'help' para ajuda."
      end
    end
  end

  private

  def display_maze
    system('clear') || system('cls') # Limpa a tela (funciona no Linux e Windows)
    
    puts "Movimentos: #{@moves} | Posição: (#{@player_row}, #{@player_col})"
    puts
    
    @maze.each_with_index do |row, row_index|
      row.each_with_index do |cell, col_index|
        if row_index == @player_row && col_index == @player_col
          print PLAYER.colorize(:green) if defined?(colorize)
          print PLAYER unless defined?(colorize)
        else
          case cell
          when ENTRANCE
            print cell.colorize(:blue) if defined?(colorize)
            print cell unless defined?(colorize)
          when EXIT
            print cell.colorize(:red) if defined?(colorize)
            print cell unless defined?(colorize)
          else
            print cell
          end
        end
      end
      puts
    end
    
    puts "\nLegenda: P = Você | E = Entrada | S = Saída | # = Parede | . = Visitado"
  end

  def move_player(direction)
    direction_info = DIRECTIONS[direction]
    new_row = @player_row + direction_info[:row]
    new_col = @player_col + direction_info[:col]

    if valid_position?(new_row, new_col)
      unless @player_row == @entrance_row && @player_col == @entrance_col
        @maze[@player_row][@player_col] = VISITED if @maze[@player_row][@player_col] == PATH
      end
      
      @player_row = new_row
      @player_col = new_col
      @moves += 1
      
      if @player_row == @exit_row && @player_col == @exit_col
        @game_won = true
      end
      
      puts "Movendo para #{direction_info[:name]}..."
    else
      puts "❌ Não é possível mover para #{direction_info[:name]}! Há uma parede ou limite."
    end
  end

  def valid_position?(row, col)
    return false if row < 0 || row >= @maze.length
    return false if col < 0 || col >= @maze[0].length
    
    cell = @maze[row][col]
    cell != WALL
  end

  def show_help
    puts "\n=== AJUDA DO LABIRINTO ==="
    puts "Comandos disponíveis:"
    puts "  W ou w - Mover para o Norte (cima)"
    puts "  S ou s - Mover para o Sul (baixo)"
    puts "  D ou d - Mover para o Leste (direita)"
    puts "  A ou a - Mover para o Oeste (esquerda)"
    puts "  help   - Mostrar esta ajuda"
    puts "  q      - Sair do jogo"
    puts "\nObjetivo: Encontre a saída (S) partindo da entrada (E)!"
    puts "Evite as paredes (#) e tente fazer o menor número de movimentos possível."
  end

  # Método para mostrar o labirinto sem jogar (útil para visualização)
  def show_maze
    puts "=== VISUALIZAÇÃO DO LABIRINTO ==="
    puts "E = Entrada | S = Saída | # = Parede | espaço = Caminho"
    puts
    
    @maze.each do |row|
      puts row.join
    end
    
    puts "\nDimensões: #{@maze.length}x#{@maze[0].length}"
    puts "Entrada: (#{@entrance_row}, #{@entrance_col})"
    puts "Saída: (#{@exit_row}, #{@exit_col})"
  end
end

# Para usar no console do Rails:
# maze = Maze.new
# maze.play

# Para apenas visualizar o labirinto:
# maze = Maze.new
# maze.show_maze
