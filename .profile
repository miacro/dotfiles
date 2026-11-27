#!/bin/sh
. ~/.profile.d/helpers

if [ -f ~/.profile.d/init/init-always ]; then
  . ~/.profile.d/init/init-always
fi

if ! myself_is_profile_loaded ||
    { myself_is_login_shell && ! myself_is_profile_loaded_locally; }; then

  myself_update_paths /usr/local
  myself_update_paths ~/.local

  if [ -f ~/.profile.d/init/init-once ]; then
    . ~/.profile.d/init/init-once
  fi

  export PATH=${PATH}:/sbin:/usr/sbin:/usr/local/sbin
  export PATH=~/node_modules/.bin:${PATH}
  export PATH=~/bin:~/bin/private:~/bin/utils:${PATH}

  myself_mark_profile_loaded
fi

