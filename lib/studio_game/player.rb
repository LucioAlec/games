require_relative 'treasure_trove'
require_relative 'playable'
module StudioGame
class Player
   include Playable
   attr_accessor :name, :health
   
   def initialize(name, health=100)
      @name = name.capitalize
      @health= health
      @found_treasures = Hash.new(0)
      #puts "Player #{@name} with a health of#{@health} created successfully at #{Time.new.strftime("%A %d/%m/%Y at %I:%M%p")}"
   end
   def to_csv
      "#{@name}, #{@health}"
   end

   def self.from_csv(line)
      name, health = line.split(',')
      player = Player.new(name, Integer(health))
   end

   def each_found_treasure
      @found_treasures.each do |name, points|
         yield Treasure.new(name, points)
      end
   end

   def points
      @found_treasures.values.reduce(0,:+)#redu
   end

   def found_treasure(treasure)
      @found_treasures[treasure.name] += treasure.points
      puts "#{@name} found #{treasure.name} worth #{treasure.points} points"
      puts "#{@name}'s treasures: #{@found_treasures}"
   end

   def score
     @health + points
   end

   def to_s
      "I'm #{@name} with health = #{@health}, points = #{points}, and score = #{score}."
   end

   def name=(new_name)
      @name=new_name.capitalize
   end

   def <=>(other)
      other.score <=> score
   end
end
end
if __FILE__ == $0
player = Player.new("moe")
puts player.name
puts player.health
player.w00t
puts player.health
player.blam
puts player.health
puts "-----------"
    berserker = Player.new("berserker", 50)
    6.times {berserker.w00t}
    2.times {berserker.blam}
    puts berserker.health
=begin
puts :health.object_id
puts :name.object_id
puts player.object_id
puts player.health.object_id
puts player.name.object_id
puts "---------"
puts :health.object_id
puts :name.object_id
puts player.object_id
puts player.health.object_id
puts player.name.object_id
=end
end
