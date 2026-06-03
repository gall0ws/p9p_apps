#!/bin/sh
#set -x

PLAN9=${PLAN9:-/Users/gall0ws/9}
SHELL=$PLAN9/bin/rc
PATH=`/bin/cat <<END | /usr/bin/tr '\n' :
$PLAN9/bin
$HOME/bin
$HOME/go/bin
$HOME/.local/bin
/opt/homebrew/bin
/opt/homebrew/sbin
/usr/local/bin
/usr/bin
/bin
/usr/local/sbin
/usr/sbin
/sbin
`
export PLAN9 SHELL PATH

acmeshell=$SHELL
prompt='; '
dump=$HOME/acme.dump
#font_var=$PLAN9/font/lucsans/unicode.8.font
#font_fix=$PLAN9/font/lucm/unicode.9.font
font_var=/mnt/font/LucidaGrande/14a/font
font_fix=/mnt/font/LucidaSans-Typewriter/14a/font
export acmeshell prompt font_fix

9p stat font  || fontsrv&
9p stat plumb || plumber&

if [ -r $dump ]; then
	load="-l $dump"
fi

cd $HOME
acme -a $load -f $font_var -F $font_fix &
exit 0
