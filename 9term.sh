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

prompt='; '
#font=$PLAN9/font/pelm/unicode.8.font
#font=$PLAN9/font/lucm/unicode.9.font
font=/mnt/font/LucidaSans-Typewriter/14a/font
wsize=600x800
export prompt

9p stat font  || fontsrv&
9p stat plumb || plumber&

cd $HOME
9term -f $font -W $wsize $PLAN9/bin/rc &
exit 0
