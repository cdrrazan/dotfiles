# Work-specific helpers for the Recognize app: VPN, AWS accounts, ngrok,
# app setup tasks and local SSL servers.

# RecognizeApp
# VPN
alias recognize_vpn="sudo openvpn --config client.ovpn --auth-user-pass --auth-retry interact"

# AWS
# Helpers for the work AWS accounts. Profiles are named recognize-<env>,
# e.g. `fire_aws_console patagonia` sets the region, selects the
# recognize-patagonia profile, signs in via SSO and opens a console with
# the project's bin/aws/shell (run it from that project's root).
### aws_region
alias aws_region="export AWS_REGION=us-west-2"

### Usage - aws_profile patagonia
function aws_profile() {
  export AWS_PROFILE=recognize-"$1"
}

### Usage - aws_sso_login patagonia
function aws_sso_login() {
  aws sso login --profile recognize-"$1"
}

### Usage - aws_console patagonia
function aws_console() {
  MEMORY_OVERRIDE=1024 bin/aws/shell "$1"
}

# --- Aggregated command ---
# Usage: fire_aws_console patagonia
fire_aws_console() {
  local env_name="$1"

  if [[ -z "$env_name" ]]; then
    echo "Usage: fire_aws_console <env_name>"
    return 1
  fi

  aws_region
  aws_profile "$env_name"
  aws_sso_login "$env_name"
  aws_console "$env_name"
}

# ngrok
alias ngrok4="ngrok http --host-header=recognizedev4.ngrok.io --subdomain=recognizedev4 50000 --basic-auth 'username:password'"

# setup
alias dev_recognize="RAILS_ENV=development bin/rake recognize:init"
alias test_recognize="RAILS_ENV=test bin/rake recognize:init"
alias planet_data="rake recognize:prep_planet"
alias initech_data="rake recognize:prep_initech"
alias office_data="rake recognize:prep_theoffice"

# Multiple Server
alias recognize_server="puma --config config/puma.rb --preload -b \"ssl://127.0.0.1:50000?key=$HOME/.ssl/server.key&cert=$HOME/.ssl/server.crt\""
alias recognize_alt_server="puma --config config/puma.rb --preload -b \"ssl://127.0.0.1:50001?key=$HOME/.ssl/server.key&cert=$HOME/.ssl/server.crt\""
