require_relative 'auditable'
module StudioGame
class LoadedDie
    include Auditable
    attr_reader :number

    def roll
        numbers = [1,1,2,5,6,6]
        #numbers = [1,2,3,4,5,6]
        @number = numbers.sample
        audit
        @number
    end
end
end