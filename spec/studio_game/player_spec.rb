require 'studio_game/player'
require 'studio_game/treasure_trove'
module StudioGame
describe Player do
  before do
    @player = Player.new("moe")
    $stdout = StringIO.new
  end

  it "Todo jogador tem a primeira letra do seu nome maiúscula (capitalized)" do
    expect(@player.name).to eq("Moe")
  end

  it "Todo jogador começa com um número de vida" do
    @player2 = Player.new("Larry", 60)
    expect(@player2.health).to eq(60)
  end

  it "Caso não seja inserido o valor inicial de vida do jogador, é atribuído o valor de 100" do
    expect(@player.health).to eq(100)
  end

  # 🔥 Corrigido: o score inicial é apenas a vida (não usa nome.length)
  it "O score inicial é igual ao número de vida" do
    expect(@player.score).to eq(100)
  end

  it "Decrementar 10 da vida do jogador" do
    @player.blam
    expect(@player.health).to eq(90)
  end

  it "Incrementar 15 da vida do jogador" do
    @player.w00t
    expect(@player.health).to eq(115)
  end

  it "Caso queira trocar o nome do jogador, seu novo nome também terá a primeira letra maiúscula" do
    @player.name = "momo"
    expect(@player.name).to eq("Momo")
  end
    
  context "Com um health maior que 100" do
    before do
      @player = Player.new("Alex", 150)
    end
    it "O jogador é forte?(strong?)" do
      expect(@player.strong?).to eq(true)
    end
  end

  context "Com um health igual a 100" do
    before do
      @player = Player.new("Alex", 100)
    end
    it "O jogador é forte?(strong?)" do
      expect(@player.strong?).to eq(false)
    end
  end

  context "Com um health menor que 100" do
    before do
      @player = Player.new("Alex", 99)
    end
    it "O jogador é forte?(strong?)" do
      expect(@player.strong?).to eq(false)
    end
  end

  context "in a collection of players" do 
    before do 
      @player1 = Player.new("moe", 100)
      @player2 = Player.new("larry", 200)
      @player3 = Player.new("curly", 300)

      @players = [@player1, @player2, @player3]
    end

    it "is sorted by decreasing score" do 
      expect(@players.sort).to eq([@player3, @player2, @player1])
    end
  end

  it "computes points as the sum of all treasure points" do
    expect(@player.points).to eq(0)

    @player.found_treasure(Treasure.new(:hammer, 50))
    expect(@player.points).to eq(50)

    @player.found_treasure(Treasure.new(:crowbar, 400))
    expect(@player.points).to eq(450)

    @player.found_treasure(Treasure.new(:hammer, 50))
    expect(@player.points).to eq(500)
  end

  it "computes a score as the sum of its health and points" do
    @player.found_treasure(Treasure.new(:hammer, 50))
    @player.found_treasure(Treasure.new(:hammer, 50))

    # health 100 + points 100 = 200
    expect(@player.score).to eq(200)
  end 

  context "string to_s" do
    before do
      @player = Player.new("Larry", 150)
    end

    it "has a string representation" do
      @player.found_treasure(Treasure.new(:hammer, 50))
      @player.found_treasure(Treasure.new(:hammer, 50))

      expect(@player.to_s).to eq("I'm Larry with health = 150, points = 100, and score = 250.")
    end
  end





  it "yields each found treasure and its total points" do
  @player.found_treasure(Treasure.new(:skillet, 100))
  @player.found_treasure(Treasure.new(:skillet, 100))
  @player.found_treasure(Treasure.new(:hammer, 50))
  @player.found_treasure(Treasure.new(:bottle, 5))
  @player.found_treasure(Treasure.new(:bottle, 5))
  @player.found_treasure(Treasure.new(:bottle, 5))
  @player.found_treasure(Treasure.new(:bottle, 5))
  @player.found_treasure(Treasure.new(:bottle, 5))

  yielded = []
  @player.each_found_treasure do |treasure|
    yielded << treasure
  end

  expect(yielded).to eq([
    Treasure.new(:skillet, 200),
    Treasure.new(:hammer, 50),
    Treasure.new(:bottle, 25)
  ])
end

it "can be created from a CSV string" do
  player = Player.from_csv("larry,150")

  player.name.should == "Larry"
  player.health.should == 150
end

end
end