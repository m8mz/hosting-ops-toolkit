#!/bin/bash
# WPCFG
# Created by Marcus
# Professional Services Script

wpconn=( $(awk -F "'" "/^define\('DB_[NUPH]/{print \$4}" wp-config.php) )
DB_NAME=${wpconn[0]}
DB_USER=${wpconn[1]}
DB_PASSWORD=${wpconn[2]}
DB_HOST=${wpconn[3]}

if [ -e wp-config.php.bk ]; then
        cp -f wp-config.php wp-config.php.orig
else
        cp -f wp-config.php wp-config.php.bk
fi
function numgen() {
        < /dev/urandom tr -dc 0-9 | head -c${1:-6};echo;
}
function newpass() {
        < /dev/urandom tr -dc _A-Z-a-z-0-9 | head -c${1:-8};echo;
}
confignum=$(numgen)
fusername=$(pwd -P | cut -d'/' -f5)
test_one=$(grep -oP "^([\w]{2,3}\.\w+)$" <<< "$fusername")
if [[ ${test_one} == ' ' ]]
then
        fusername=$(pwd -P | cut -d'/' -f6)
        test_two=$(grep -oP "^([\w]{2,3}\.\w+)$" <<<"$fusername")
        if [[ ${test_two} == ' ' ]]
        then
                echo -n "What is the username? "
                read fusername
        fi
fi
userext=$(echo $fusername | cut -d'.' -f1)
username=$(echo $fusername | cut -d'.' -f2)
case $userext in

        qs)
                prop="quillsupport"
        ;;

        zep)
                prop="zephyrhosting"
        ;;

        grm)
                prop="greenmarble"
        ;;

        ntg)
                prop="nametag"
        ;;

        nmh)
                prop="namehost"
        ;;

        c9)
                prop="comma9hosting"
        ;;

        pix)
                prop="pixelster"
        ;;

        sw)
                prop="swiftcgi"
        ;;

        zh)
                prop="zhostly"
        ;;

        dr)
                prop="doorhost"
        ;;

        hap)
                prop="happygoat"
        ;;

        fp)
                prop="freepurple"
        ;;

        orb)
                prop="orbitat"
        ;;

        stc)
                prop="sitecentral"
        ;;

        pys)
                prop="parkyoursite"
        ;;

        mb)
                prop="megabazaar"
        ;;

        cf)
                prop="campfirehosting"
        ;;

        myp)
                prop="mypaper"
        ;;

        myw)
                prop="mywatt"
        ;;

        mnt)
                prop="mynametag"
        ;;

        wc)
                prop="webcabins"
        ;;

        msh)
                prop="meshhosting"
        ;;

        zap)
                prop="zapweb"
        ;;

        pl)
                prop="plainhost"
        ;;

        st)
                prop="steadyhosting"
        ;;

        nim)
                prop="nimble"
        ;;

        bl)
                prop="beginlogic"
        ;;

        cn)
                prop="coastnet"
        ;;

        cl)
                prop="cloudlane"
        ;;

        vc)
                prop="vpschain"
        ;;

        wfa)
                prop="webhost4ages"
        ;;

        zx)
                prop="zorvex"
        ;;

        twh)
                prop="theirwebhosting"
        ;;

        *)
                prop="shopville"
        ;;
esac
dbname="wp_db_$confignum"
dbuser="wp_user_$confignum"
dbpass=$(newpass)
dbhost=$username.$prop'mysql.com'
sed -i "s,define('DB_NAME'\, '$olddbname')\;,define('DB_NAME'\, '$dbname')\;," wp-config.php
sed -i "s,define('DB_USER'\, '$olddbuser')\;,define('DB_USER'\, '$dbuser')\;," wp-config.php
sed -i "s,define('DB_PASSWORD'\, '$olddbpass')\;,define('DB_PASSWORD'\, '$dbpass')\;," wp-config.php
sed -i "s,define('DB_HOST'\, '$olddbhost')\;,define('DB_HOST'\, '$dbhost')\;," wp-config.php

echo "Old Config Info:"
echo "  Database: $olddbname"
echo "  User: $olddbuser"
echo "  Password: $olddbpass"
echo "  Host: $olddbhost"
echo "New Config Generated:"
echo "  Database: $dbname"
echo "  User: $dbuser"
echo "  Password: $dbpass"
echo "  Host: $dbhost"
