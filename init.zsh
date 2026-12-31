# shellcheck shell=bash
######################################################################
#<
#
# Function: p6df::modules::pi::aliases::init(_module, _dir)
#
#  Args:
#	_module -
#	_dir -
#
#>
######################################################################
p6df::modules::pi::aliases::init() {
  local _module="$1"
  local _dir="$2"

  # never "pi": p6-zsh-pnpm-plugin owns it (pnpm install)
  p6_alias "pia" "command pi"
  p6_alias "piac" "command pi --continue"
  p6_alias "piar" "command pi --resume"
  p6_alias "piap" "command pi --print"

  p6_return_void
}

######################################################################
#<
#
# Function: p6df::modules::pi::home::symlinks()
#
#  Environment:	 HOME P6_DFZ_SRC_P6M7G8_DOTFILES_DIR PI_CODING_AGENT_DIR
#>
######################################################################
p6df::modules::pi::home::symlinks() {

  local src="$P6_DFZ_SRC_P6M7G8_DOTFILES_DIR/p6df-pi/share/agent"
  local dst="${PI_CODING_AGENT_DIR:-$HOME/.pi/agent}"

  p6_dir_mk "$dst"

  # p6_file_symlink is a bare ln -s, so only missing names are linked and an
  # existing file is left alone; to adopt the repo copy, move that file aside.
  # The agent dir itself stays real: pi keeps auth.json and sessions/ there.
  local f
  for f in settings.json keybindings.json; do
    if ! test -e "$dst/$f" && ! test -L "$dst/$f"; then
      p6_file_symlink "$src/$f" "$dst/$f"
    fi
  done

  p6_return_void
}

######################################################################
#<
#
# Function: p6df::modules::pi::external::brews()
#
#>
######################################################################
p6df::modules::pi::external::brews() {

  p6df::core::homebrew::cli::brew::install pi-coding-agent

  p6_return_void
}

######################################################################
#<
#
# Function: words pi = p6df::modules::pi::profile::mod()
#
#  Returns:
#	words - pi
#
#  Environment:	 PI_CODING_AGENT_DIR
#>
######################################################################
p6df::modules::pi::profile::mod() {

  p6_return_words 'pi' '$PI_CODING_AGENT_DIR'
}
