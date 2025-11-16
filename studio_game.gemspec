Gem::Specification.new do |s|
  s.name         = "studio_game_alec"
  s.version      = "1.0.1"
  s.author       = "LucioAlec"
  s.email        = "lucioalec@gmail.com"
  #s.homepage    = "INSERT HOMEPAGE URL HERE"
  s.summary      = "Play a game with a roll die"
  readme         = %w[README.md README].find { |f| File.exist?(File.join(__dir__, f)) }
  s.description  = readme ? File.read(File.join(__dir__, readme)) : 'Studio_game gem'
  s.licenses     = ['MIT']

  s.files       = Dir['bin/*', 'lib/**/*'] + %w[LICENSE README README.md].select { |f| File.exist?(File.join(__dir__, f)) }
  s.bindir      = 'bin'  
  s.test_files    = Dir["spec/**/*"]
  s.executables   = [ 'studio_game' ]

  s.required_ruby_version = '>=2.5'
  s.add_development_dependency 'rspec', '~> 3'
end