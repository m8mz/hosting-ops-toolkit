# ~/.bashrc: executed by bash(1) for non-login shells.
# see /usr/share/doc/bash/examples/startup-files (in the package bash-doc)
# for examples

# If not running interactively, don't do anything
[ -z "$PS1" ] && return

# don't put duplicate lines or lines starting with space in the history.
# See bash(1) for more options
HISTCONTROL=ignoreboth

# append to the history file, don't overwrite it
shopt -s histappend

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
HISTSIZE=1000
HISTFILESIZE=2000

# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize

# If set, the pattern "**" used in a pathname expansion context will
# match all files and zero or more directories and subdirectories.
#shopt -s globstar

# make less more friendly for non-text input files, see lesspipe(1)
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# set variable identifying the chroot you work in (used in the prompt below)
if [ -z "$debian_chroot" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

# set a fancy prompt (non-color, unless we know we "want" color)
case "$TERM" in
    xterm-color) color_prompt=yes;;
esac

# uncomment for a colored prompt, if the terminal has the capability; turned
# off by default to not distract the user: the focus in a terminal window
# should be on the output of commands, not on the prompt
#force_color_prompt=yes

if [ -n "$force_color_prompt" ]; then
    if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
	# We have color support; assume it's compliant with Ecma-48
	# (ISO/IEC-6429). (Lack of such support is extremely rare, and such
	# a case would tend to support setf rather than setaf.)
	color_prompt=yes
    else
	color_prompt=
    fi
fi

if [ "$color_prompt" = yes ]; then
    PS1='${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
else
    PS1='${debian_chroot:+($debian_chroot)}\u@\h:\w\$ '
fi
unset color_prompt force_color_prompt

# If this is an xterm set the title to user@host:dir
case "$TERM" in
xterm*|rxvt*)
    PS1="\[\e]0;${debian_chroot:+($debian_chroot)}\u@\h: \w\a\]$PS1"
    ;;
*)
    ;;
esac

# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    alias dir='dir --color=auto'
    #alias vdir='vdir --color=auto'

    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

# some more ls aliases
alias ll="ls -oAh"
alias l="ls -A"
alias lh="ls -oAh .snapshot"
alias mlist="ls -1 | grep -i '@'"
alias myacct="cdweb myp.testuser"
alias wpplugins="cd wp-content/plugins"
alias wpthemes="cd wp-content/themes"
alias htoff='mv .htaccess .htaccessOFF'
alias hton='mv .htaccessOFF .htaccess'
alias fixdirs="find -type d -exec chmod 755 {} \; &"
alias fixfiles="find -type f -exec chmod 644 {} \; &"
alias today='echo $(date +%F)'

# Add an "alert" alias for long running commands.  Use like so:
#   sleep 10; alert
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'

# Alias definitions.
# You may want to put all your additions into a separate file like
# ~/.bash_aliases, instead of adding them here directly.
# See /usr/share/doc/bash-doc/examples in the bash-doc package.

if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

# enable programmable completion features (you don't need to enable
# this, if it's already enabled in /etc/bash.bashrc and /etc/profile
# sources /etc/bash.bashrc).
if [ -f /etc/bash_completion ] && ! shopt -oq posix; then
    . /etc/bash_completion
fi

function cs() {
  if [[ $# -eq 0 ]]; then
    cd .snapshot
  elif [[ $# -eq 1 ]]; then
    month=$(date +%m)
    day=$(expr $(date +%d) - $1)
    echo "## Changing To Snapshot of ${month}/${day} ##"
    cd .snapshot/nightly.$1
  else
    echo "[Usage: cs 3 - Ex: Change Dir to Nightly.3 ]"
  fi
}

function cw() {
  if [[ $# -eq 1 ]]; then
    cdweb $1
    cd $(pwd -P)
  elif [[ $# -eq 0 ]]; then
    var1=$(pwd | cut -d'/' -f2,3)
    var2=$(pwd | cut -d'/' -f5,6)
    cd /$var1/web/$var2
  else
    echo "Error."
  fi
}

function cm() {
  if [[ $# -eq 1 ]]; then
    cdmail $1
  elif [[ $# -eq 0 ]]; then
    username=$(pwd -P | cut -d'/' -f5)
    cdmail $username
    if [[ $? -ne 0 ]]; then
      username=$(pwd -P | cut -d'/' -f6)
      cdmail $username
    fi
  else
    echo "Error."
  fi
}

function dumb() {
  usg=$(du -sh .snapshot/nightly.$1/$2)
  month=$(date +%m)
  day=$(expr $(date +%d) - $1)
  echo "Size of Mailbox ${month}/${day}: ${usg}"
}

function wpdb() {
while [ $# -gt 0 ]
do
  case "$1" in
    -i|--import)
      sqlfile=$2
      if [[ -f wp-config.php ]]
      then
        wpconn=( $(awk -F "'" "/^define\('DB_[NUPH]/{print \$4}" wp-config.php) )
        DB_NAME=${wpconn[0]}
        DB_USER=${wpconn[1]}
        DB_PASSWORD=${wpconn[2]}
        DB_HOST=${wpconn[3]}
        echo "Importing ${sqlfile} To $dbname"
        mysql -h ${DB_HOST} -u ${DB_USER} -p${DB_PASSWORD} ${DB_NAME} < ${sqlfile}
        chk_mysql=$?
        if [[ $chk_mysql -eq 0 ]]
          then
            echo "Import Successful"
            echo -e "${GREEN}${BLINK}Filename${UNBLINK}${SET}: ${sqlfile}"
          else
            echo -e "${RED}${BLINK}MySQL${UNBLINK}${SET}: Import Error"
        fi
      else
        echo -e "${RED}${BLINK}Issue${UNBLINK}${SET}: No WordPress Config File"
      fi
    break
    ;;
    -x|--export)
      if [[ -f wp-config.php ]]
        then
          wpconn=( $(awk -F "'" "/^define\('DB_[NUPH]/{print \$4}" wp-config.php) )
          DB_NAME=${wpconn[0]}
          DB_USER=${wpconn[1]}
          DB_PASSWORD=${wpconn[2]}
          DB_HOST=${wpconn[3]}
          echo "Dumping ${DB_NAME}"
          mysqldump -h ${DB_HOST} -u ${DB_USER} -p${DB_PASSWORD} ${DB_NAME} > ${DB_NAME}_${today}.sql
          if [[ mysqldump -eq 0 ]]
            then
              chmod 600 ${DB_NAME}_${today}.sql
              echo "Dump Successful"
              echo -e "${GREEN}${BLINK}File${UNBLINK}${SET}: ${DB_NAME}_${today}.sql"
            else
              echo -e "${RED}${BLINK}MySQL${UNBLINK}${SET}: Export Error"
          fi
        else
          echo -e "${RED}${BLINK}Issue${UNBLINK}${SET}: No WordPress Config File"
      fi
    break
    ;;
     -r)
      for cfg in $(find -type f -name "wp-config.php")
        do
          DIR=`echo $cfg | sed 's,wp-config.php,,'`
          wpconn=( $(awk -F "'" '/DB_[NUPH]/{print $4}' $cfg) )
          DB_NAME=${wpconn[0]}
          DB_USER=${wpconn[1]}
          DB_PASSWORD=${wpconn[2]}
          DB_HOST=${wpconn[3]}
          echo "Dumping ${DB_NAME}"
          mysqldump -h ${DB_HOST} -u ${DB_USER} -p${DB_PASSWORD} ${DB_NAME} > ${DIR}${DB_NAME}_${today}.sql
          if [[ mysqldump -eq 0 ]]
            then
              chmod 600 ${DIR}${DB_NAME}_${today}.sql
              echo "Dump Successful"
              echo -e "${GREEN}${BLINK}File${UNBLINK}${SET}: ${DIR}${DB_NAME}_${today}.sql"
            else
              echo -e "${RED}${BLINK}MySQL${UNBLINK}${SET}: Export Error"
          fi
      done
    break
    ;;
  esac
done
}

function wpdebug() {
	if [[ $# -eq 1 ]]
	  then
	    if [[ $1 == 'on' ]]; then
	        sed -i "s,'WP_DEBUG'\, false,'WP_DEBUG'\, true," wp-config.php
	        echo -e "WP DEBUG = ${GREEN}ON${SET}"
	    elif [[ $1 == 'off' ]]; then
	        sed -i "s,'WP_DEBUG'\, true,'WP_DEBUG'\, false," wp-config.php
	        echo -e "WP DEBUG = ${RED}OFF${SET}"
	    else
	        echo -e "${BLINK}${GREEN}USAGE${SET}${UNBLINK}: wpdebug (on|off)"
	    fi
	else
	  echo -e "${BLINK}${GREEN}USAGE${SET}${UNBLINK}: wpdebug (on|off)"
	fi
}

function wpup() {
	wpconn=( $(awk -F "'" "/^define\('DB_[NUPH]/{print \$4}" wp-config.php) )
	DB_NAME=${wpconn[0]}
	DB_USER=${wpconn[1]}
	DB_PASSWORD=${wpconn[2]}
	DB_HOST=${wpconn[3]}

	while [ $# -gt 0 ]
	  do
	        case "$1" in
	        -h)
	                        sed -ie "s,^define\(\"DB_HOST'\, '${DB_HOST}',^define\(\"DB_HOST'\, '${2}'," wp-config.php
	                        echo -e "${RED}OLD HOST${SET}: ${DB_HOST}"
	                        echo -e "${GREEN}NEW HOST${SET}: $2"
	                        break
	      ;;
	        -u)
	                        sed -ie "s,^define\(\"DB_USER'\, '${DB_USER}',^define\(\"DB_USER'\, '${2}'," wp-config.php
	                        echo -e "${RED}OLD USER${SET}: ${DB_USER}"
	                        echo -e "${GREEN}NEW USER${SET}: $2"
	                        break
	        ;;
	        -d)
	                        sed -ie "s,^define\(\"DB_NAME'\, '${DB_NAME}',^define\(\"DB_NAME'\, '${2}'," wp-config.php
	                        echo -e "${RED}OLD DATABASE${SET}: ${DB_NAME}"
	                        echo -e "${GREEN}NEW DATABASE${SET}: $2"
	                        break
	        ;;
	        -p)
	                        sed -ie "s,^define\(\"DB_PASSWORD'\, '${DB_PASSWORD}',^define\(\"DB_PASSWORD'\, '${2}'," wp-config.php
	                        echo -e "${RED}OLD PASSWORD${SET}: ${DB_PASSWORD}"
	                        echo -e "${GREEN}NEW PASSWORD${SET}: $2"
	                        break
	        ;;
	        -f)
	                        PREFIX=$(grep -i 'table_prefix' wp-config.php | cut -d"'" -f2)
	                        sed -i "s,\$table_prefix = '${PREFIX}'\;,$table_prefix = '$2'\;," wp-config.php
	                        echo -e "${RED}OLD HOST${SET}: ${PREFIX}"
	                        echo -e "${GREEN}NEW HOST${SET}: $2"
	                        break
	        ;;
	        *)
	                echo -e "${BLINK}${GREEN}USAGE${SET}${UNBLINK}: $0 [-h HOST] [-u USER] [-p PASS] [-f PREFIX]"
	                break
	        ;;
	    esac
	  done
}

function wpurl() {
	if [ -e wp-config.php ]
	then
	  PREFIX=$(grep -i 'table_prefix' wp-config.php | cut -d"'" -f2)
	  wpconn=( $(awk -F "'" "/^define\('DB_[NUPH]/{print \$4}" wp-config.php) )
	  DB_NAME=${wpconn[0]}
	  DB_USER=${wpconn[1]}
	  DB_PASSWORD=${wpconn[2]}
	  DB_HOST=${wpconn[3]}
	    if [[ $1 == '-n' ]]; then
		    mysql -h ${DB_HOST} -u ${DB_USER} -p${DB_PASSWORD} -D ${DB_NAME} -e "UPDATE ${PREFIX}options SET option_value = '$2' WHERE option_name = 'siteurl' OR option_name = 'home';"
	    elif [[ $1 == '-h' ]]; then
		    mysql -h ${DB_HOST} -u ${DB_USER} -p${DB_PASSWORD} -D ${DB_NAME} -e "UPDATE ${PREFIX}options SET option_value = '$2' WHERE option_name = 'home';"
	    elif [[ $1 == '-s' ]]; then
		    mysql -h ${DB_HOST} -u ${DB_USER} -p${DB_PASSWORD} -D ${DB_NAME} -e "UPDATE ${PREFIX}options SET option_value = '$2' WHERE option_name = 'siteurl';"
	    fi
	  SITE_URL=$(mysql -h ${DB_HOST} -u ${DB_USER} -p${DB_PASSWORD} -D ${DB_NAME} -se "SELECT option_value FROM ${PREFIX}options WHERE option_name = 'siteurl';" | cut -f2)
	  HOME_URL=$(mysql -h ${DB_HOST} -u ${DB_USER} -p${DB_PASSWORD} -D ${DB_NAME} -se "SELECT option_value FROM ${PREFIX}options WHERE option_name = 'home';" | cut -f2)
	  echo -e "${BLUESH}Database${SETSH}: ${DB_NAME}"
	  echo -e "${GREEN}Home URL${SET}: $HOME_URL"
	  echo -e "${GREEN}Site URL${SET}: ${SITE_URL}"
	else
	  echo -e "${RED}${BLINK}Issue${UNBLINK}${SET}: No WordPress Config File"
	fi
}


function wpuser() {
if [ -e wp-config.php ]
then
wpconn=( $(awk -F "'" "/^define\('DB_[NUPH]/{print \$4}" wp-config.php) )
DB_NAME=${wpconn[0]}
DB_USER=${wpconn[1]}
DB_PASSWORD=${wpconn[2]}
DB_HOST=${wpconn[3]}
PREFIX=$(grep -i 'table_PREFIX' wp-config.php | cut -d"'" -f2)
randnum=$(< /dev/urandom tr -dc 0-9 | head -c3)
user="supportadmin_${randnum}"
pass=$(< /dev/urandom tr -dc _A-Z-a-z-0-9 | head -c12)
while [ $# -gt 0 ]
do
case "$1" in
-n)
if [[ ! -z $2 ]]; then
  pass="$2"
fi
  mysql -h ${DB_HOST} -u ${DB_USER} -p${DB_PASSWORD} -D ${DB_NAME} <<EOF
  INSERT INTO ${PREFIX}users (user_login, user_pass, user_nicename, user_email, user_status)
  VALUES ('$user',MD5('$pass'), 'firstname lastname', 'email@example.com', '0');
  INSERT INTO ${PREFIX}usermeta (umeta_id, user_id, meta_key, meta_value)
  VALUES (NULL, (Select max(id) FROM ${PREFIX}users), '${PREFIX}capabilities', 'a:1:{s:13:"administrator";s:1:"1";}');
  INSERT INTO ${PREFIX}usermeta (umeta_id, user_id, meta_key, meta_value)
  VALUES (NULL, (Select max(id) FROM ${PREFIX}users), '${PREFIX}user_level', '10');
EOF
echo -e "${GREEN}${BLINK}User Credentials${UNBLINK}${SET}"
echo "Username: $user"
echo "Password: $pass"
break
;;
-l)
mysql -h ${DB_HOST} -u ${DB_USER} -p${DB_PASSWORD} -D ${DB_NAME} <<EOF
SELECT * FROM ${PREFIX}users\G
EOF
break
;;
-u)
if [[ ! -z $3 ]]; then
  pass="$3"
fi
mysql -h ${DB_HOST} -u ${DB_USER} -p${DB_PASSWORD} -D ${DB_NAME} <<EOF
UPDATE ${DB_NAME}.${PREFIX}users SET user_pass = MD5('$pass') WHERE user_login = '$2'
EOF
echo -e "${GREEN}${BLINK}User Credentials${UNBLINK}${SET}"
echo "Username: $2"
echo "Password: $pass"
break
;;
-f)
mysql -h ${DB_HOST} -u ${DB_USER} -p${DB_PASSWORD} -D ${DB_NAME} <<EOF
SELECT * FROM ${DB_NAME}.${PREFIX}users WHERE user_login LIKE '%${2}%'\G
EOF
break
;;
-d)
userid=$(mysql -h ${DB_HOST} -u ${DB_USER} -p${DB_PASSWORD} -D ${DB_NAME} -e "SELECT ID FROM ${DB_NAME}.${PREFIX}users WHERE user_login = '$2'\G" | cut -d":" -f2 | cut -d" " -f2 | cut -d"." -f2 | sed '/^$/d')
echo -n "Confirm [y/yes]: "
read user_confirmation
if [[ $user_confirmation == 'yes' ]] || [[ $user_confirmation == 'y' ]]; then
mysql -h ${DB_HOST} -u ${DB_USER} -p${DB_PASSWORD} -D ${DB_NAME} <<EOF
DELETE FROM ${PREFIX}usermeta WHERE user_id = '$userid' AND meta_key = '${PREFIX}capabilities';
DELETE FROM ${PREFIX}usermeta WHERE user_id = '$userid' AND meta_key = '${PREFIX}user_level';
DELETE FROM ${PREFIX}users WHERE user_login = '$2';
EOF
echo -e "${RED}Deleted${SET}: $2"
else
echo -e "Usage: wpuser [-n <PASSWORD>] [-l] [-u USER <PASSWORD>] [-f STRING] [-d USER]"
fi
break
;;
esac
done
else
  echo -e "${RED}${BLINK}Issue${UNBLINK}${SET}: No WordPress Config File"
fi
}

function wptheme() {
  dbname=$(grep -i 'DB_NAME' wp-config.php | cut -d"'" -f4)
  dbuser=$(grep -i 'DB_USER' wp-config.php | cut -d"'" -f4)
  dbpass=$(grep -i 'DB_PASSWORD' wp-config.php | cut -d"'" -f4)
  dbhost=$(grep -i 'DB_HOST' wp-config.php | cut -d"'" -f4)
  prefix=$(grep -i 'table_prefix' wp-config.php | cut -d"'" -f2)
  template=$(mysql -h $dbhost -u $dbuser -p$dbpass -D $dbname -se "SELECT option_value FROM ${prefix}options WHERE option_name = 'template';" | cut -f2)
  stylesheet=$(mysql -h $dbhost -u $dbuser -p$dbpass -D $dbname -se "SELECT option_value FROM ${prefix}options WHERE option_name = 'stylesheet';" | cut -f2)
  echo "current template = $template"
  echo "current stylesheet = $stylesheet"
  if [[ $# -eq 1 ]]
    then
      mysql -h $dbhost -u $dbuser -p$dbpass -D $dbname -e "UPDATE ${prefix}options SET option_value = $1 WHERE option_name = 'stylesheet';"
      mysql -h $dbhost -u $dbuser -p$dbpass -D $dbname -e "UPDATE ${prefix}options SET option_value = $1 WHERE option_name = 'template';"
      new_template=$(mysql -h $dbhost -u $dbuser -p$dbpass -D $dbname -se "SELECT option_value FROM ${prefix}options WHERE option_name = 'template';" | cut -f2)
      new_stylesheet=$(mysql -h $dbhost -u $dbuser -p$dbpass -D $dbname -se "SELECT option_value FROM ${prefix}options WHERE option_name = 'stylesheet';" | cut -f2)
      echo "Old Template: $template"
      echo "Old Stylesheet: $template"
      echo "New Template: $new_template"
      echo "New Stylesheet: $new_stylesheet"
  fi
}

function wpinfo() {
	if [[ -f wp-config.php ]]; then
	        wpconn=( $(awk -F "'" "/^define\('DB_[NUPH]/{print \$4}" wp-config.php) )
	        DB_NAME=${wpconn[0]}
	        DB_USER=${wpconn[1]}
	        DB_PASSWORD=${wpconn[2]}
	        DB_HOST=${wpconn[3]}
	        prefix=$(grep -i 'table_prefix' wp-config.php | cut -d"'" -f2)
	        version=$(grep -i "wp_version =" wp-includes/version.php | cut -d"'" -f2)
	        echo "${GREEN}Database${SET}: ${DB_NAME}"
	        echo "${GREEN}User${SET}: ${DB_USER}"
	        echo "${GREEN}Password${SET}: ${DB_PASSWORD}"
	        echo "${GREEN}Host${SET}: ${DB_HOST}"
	        echo "${GREEN}TablePrefix${SET}: $prefix"
	        echo "${GREEN}WP Version${SET}: $version"
	else
	        echo -e "${RED}${BLINK}Issue${UNBLINK}${SET}: No WordPress Config File"
	fi
}

function phpinfo() {
	echo '<?php phpinfo(); ?>' > phpinfo.php
}
function dbfix() {
for arg in "$@"
do
    echo "Fixing timestamp for $arg"
    sed -i "s,'CURRENT_TIMESTAMP',CURRENT_TIMESTAMP,g" $arg
done
}
