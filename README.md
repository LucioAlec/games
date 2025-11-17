# StudioGame (Alec)
Terminal-based Ruby game with **players, dice, treasures, and player variations** (Clumsy and
Berserk), packaged as a gem.
> Gem name (example): studio_game_alec
---
## Installation and execution
### Running directly from the source code
Inside the project directory:
ruby bin/studio_game
If you don't provide a players file via CLI, the script uses players.csv in the bin/ folder by default.
It also works by passing a CSV on the command line:
ruby bin/studio_game my_favorite_players.csv
### As a gem (local)
Package and install locally:
gem build studio_game.gemspec
gem install studio_game_alec-.gem
Then run:
studio_game
---
## Project structure
games/
bin/
studio_game
players.csv
lib/studio_game/
auditable.rb
berserk_player.rb
clumsy_player.rb
die.rb
game.rb
game_turn.rb
loaded_die.rb
playable.rb
player.rb
treasure_trove.rb
spec/studio_game/
LICENSE
README.md
studio_game.gemspec
---
## Main concepts
- Player: name, health, treasures, score.
- Playable mixin: w00t, blam, strong?.
- TreasureTrove: treasures and .random.
- Die / LoadedDie: rolls values; includes Auditable.
- Auditable: logs rolls.
- Game: loads CSV, runs rounds, writes high scores.
- GameTurn: executes one turn.
- ClumsyPlayer / BerserkPlayer: modified behaviors.
---
## Tests
rspec
---
## CSV Format
Moe,100
Larry,60
Curly,125
---
## High Scores
---
## Development tips
- Use require 'studio_game/file'
- Fallback for $LOAD_PATH
- Specs redirect STDOUT
---
## License
MIT – see the LICENSE file.
