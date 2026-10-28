export def main [] {
  ###Setting Up Toggles File###
  if not ($nu.data-dir | path exists) {
      mkdir $nu.data-dir
  }
  if not ($nu.data-dir | path join "toggles" | path exists) {
      "" | save -f ($nu.data-dir | path join "toggles")
  }

###Sourcing Functions###
# $env.PERSISTENT_TOGGLES = ($nu.data-dir | path join "toggles" | open | from json)
  const functions_path = ($nu.default-config-dir | path join "functions")
  const config_path = ($functions_path | path dirname)
# if not ($functions_path | path exists) {
      # mkdir $functions_path
      # print "Nu shell scripts are to be stored at:" $functions_path
# }
# if not ($functions_path | path join "mod.nu" | path exists) {
      # touch ($functions_path | path join "mod.nu")
# }
# use $functions_path *
###End of function section###

###End of Section ###


###Pywal Colors###
  let colors = ( 
      try {
          $env.PERSISTENT_TOGGLES | find "colors" | get value | get 0 | str trim | into bool
      } catch {
      false
      }
  )
# Define the file path string first.
  if ($colors and (which wal | is-not-empty) and not ((tty) =~ "tty")) {
      mut user_wall_path = $env.PERSISTENT_TOGGLES | find "wallpath" | get value? | get 0?
      if (($user_wall_path | path type) == "file") {
        $user_wall_path = ((cat $user_wall_path) | lines | get 0)
      }
      let wallpath = ( $user_wall_path | default --empty ( "~/Pictures/Wallpapers/.current_wallpaper" | path expand ))
      job spawn { ^setsid wal -tqi $wallpath | ignore } }
###End of section###

  source ($config_path | path join "userenv.nu")

###AutoStarts###
  const startup_scripts = ($config_path | path join startup_scripts/)
  if ($startup_scripts | path exists ) {
      source ($startup_scripts | path join startup.nu)
  }
  if ($nu.os-info.name == "linux" or $nu.os-info.name =~ "bsd") {
      # wm
  }
# init-all ##Initialize the keybinds for fzf integration
# astart
}
###End Of section###

###Nushell Variables###
if (which starship | is-not-empty) {
  $env.PROMPT_COMMAND = {|| 
    # The default Starship command for Nushell
    starship prompt
  }
}
$env.config.show_banner = false
$env.PROMPT_INDICATOR = {|| " " }
$env.PROMPT_INDICATOR_VI = {|| " " }

main
