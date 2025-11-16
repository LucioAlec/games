   require_relative 'player'
   require_relative 'die'
   require_relative 'game_turn'
   require_relative 'treasure_trove'
   require 'csv'
   module StudioGame
   class Game


   attr_reader :title
   def initialize(title)
      @title = title
      @players = []
   end

   def high_score_entry(player)
        formatted_name = player.name.ljust(20, '.')
         "#{formatted_name} #{player.score}"
   end
=begin
   def load_players(from_file)
      File.readlines(from_file).each do |line|
         add_player(Player.from_csv(line))
      end
   end
=end
   def load_players(from_file)
      CSV.foreach(from_file) do |row| 
         player = Player.new(row[0], row[1].to_i)
         add_player(player)
      end
   end

   def save_high_scores(to_file = "high_score.txt")
      File.open(to_file, "w") do |file|
            file.puts "#{@title} High Scores: "
            @players.sort.each do |player|
            puts high_score_entry(player)
            file.puts player.to_csv
            end
      end
   end

   def add_player(player)
      @players << player #@players.push(player)
   end

   def play(rounds)
      puts "There are #{@players.size} players in #{@title}:"
      @players.each do |p|
         puts p
      end

      treasures = TreasureTrove::TREASURES
      puts "\nThere are #{treasures.size} treasures to be found: "

      treasures.each do |t|
         puts "A #{t.name} is worth #{t.points} points"
      end
      puts "---------------------------------"


      1.upto(rounds) do |r|
         if block_given?
            break if yield
         end
         puts "\nRound #{r}:"
      @players.each do |p|
         puts"---------------------------------"
         GameTurn.take_turn(p)
         #treasure = TreasureTrove.random
         #p.found_treasure(treasure)
         puts p
      end
   end


   end
      def print_name_and_score(player)
       puts "#{player.name} Score: (#{player.score})"
      end

      def total_points
         @players.reduce(0) do |sum,p|
            sum + p.points
         end
      end

   def print_stats 
      strong_players, wimpy_players = @players.partition {|player| player.strong?}  

      puts "\n#{@title} Statistics: "
      

      puts "\n#{strong_players.size} strong players: "
      strong_players.each do |player|
       print_name_and_score(player)
      end

      puts "\n#{wimpy_players.size} wimpy players:"
      wimpy_players.each do |player|
        print_name_and_score(player)
      end
      #sorted_players = @players.sort {|a,b| b.score <=> a.score}
      puts "\n"
      puts "\n#{@title} High scores: "
      @players.sort.each do |p|
             puts high_score_entry(p)
         puts "#{p.name}'s points total:"
         p.each_found_treasure do |trea|
            puts "#{trea.points} total #{trea.name} points"
         end
         puts "#{p.points} grand total points"
         puts "\n"
      end

      puts "#{total_points} total points from treasures found"
   end

end
end

if __FILE__ ==$0
player1 = Player.new("Juninho", 60)
chipmunks = Game.new("chipmunks")
chipmunks.add_player(player1)
chipmunks.play(2)
#puts player1.health
end


=begin
         treasure = TreasureTrove.random
         puts "#{p.name} found a #{treasure.name} worth #{treasure.points} points"
         puts p
=end