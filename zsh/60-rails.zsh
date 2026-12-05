# Ruby on Rails development: test runners, local servers, deployment.

# Web App Development
# Jetbrains RubyMine
# alias mine="~/.local/bin/rubymine"

# MySQL Sandbox
alias msql="mysql --user=root --password=msandbox --host=127.0.0.1 --port=5724"

# Ruby on Rails
alias r="bin/rspec --format documentation"
alias bers="bundle exec rspec"

# Overmind 
alias local_server="overmind s -f Procfile-local.dev"
alias ngrok_server="overmind s -f Procfile.dev -p 49900"

# Web App Deployment
# Heroku
alias heroku-deploy="git push heroku master && heroku run rake db:migrate && heroku restart"

# SERVER SH
alias alpha="rails s"
alias delta="rails s -p 3001"
alias foxtrot="rails s -p 3002"
alias zulu="rails s -p 3003"

# Temporary Alias
alias rs="git checkout master && rvm use 2.3.1 && rails s"
alias rr="git checkout rb-upgrade-version && rvm use 2.6.5 && rails s"
alias process="rake db:drop && rake db:create && rake db:migrate && rake db:seed && rake demo:populate_client_accounts[demo] && rake fetch_companies['demo']"
