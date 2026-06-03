#!/bin/bash

icns=spaceglenda.icns

for cmd in 9term acme; do
    appname=`echo $cmd | awk '{printf "%c%s", toupper(substr($0,0,1)), substr($0,2)}'`
    app=${appname}.app
    test -d $app && rm -rf $app
    set -x
    mkdir -p ${app}/Contents/{MacOS,Resources}
    printf "APPL%s\n\n" $appname > ${app}/Contents/PkgInfo
    sed -e "s/XXX/$appname/g" -e "s/YYY/$cmd/g" < Info.plist > ${app}/Contents/Info.plist
    cp $icns ${app}/Contents/Resources/
    cp ${cmd}.sh ${app}/Contents/MacOS/${cmd}
    chmod +x ${app}/Contents/MacOS/${cmd}
    set +x
done
