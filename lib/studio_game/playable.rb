module StudioGame
module Playable   
   def blam #-10 health
    self.health -= 10
    puts "#{name} got blammed!"
   end

   def w00t #+15 health
    self.health += 15
    puts "#{name} got w00ted!"
    end

    def strong?
    health>100
    end


end 
end