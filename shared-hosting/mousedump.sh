#!/bin/bash


#Determine Needed Info
if [ -n "$1" ]; then
	dbname=$2
	if [ -n "$2" ]; then
		if [ $(userdir $1 | grep Web | awk '{print $3}') == "None" ]; then
			printf "Account not found\n"
		else
		lookup() {
		case $1 in
			*qs.*)
				dc="east"
				sqlserver="quillsupportmysql.com"
				dbi=$(echo $CNAME | cut -f1 -d ".");

			;;

			*zep.*)
				dc="west"
				sqlserver="zephyrmysql.com"
				dbi=$(echo $CNAME | cut -f1 -d "." | cut -d "-" -f2);
			;;

			*grm.*)
				dc="east"
				sqlserver="greenmarblemysql.com"
				dbi="greenmarble"
			;;

			*ntg.*)
				dc="east"
				sqlserver="nametagmysql.com"
				dbi=$(echo $CNAME | cut -f1 -d "." | cut -d "-" -f2);
			;;

			*nmh.*)
				dc="east"
				sqlserver="namehostmysql.com"
				dbi="namehost"
			;;

			*c9.*)
				dc="west"
				sqlserver="comma9hosting.com"
				dbi=$(echo $CNAME | cut -f1 -d "." | sed s/mysql/c9/g);
			;;

			*pix.*)
				dc="west"
				sqlserver="pixelstermysql.com"
				dbi=$(echo $CNAME | cut -f1 -d "." | cut -d "-" -f2)
			;;

			*zh.*)
				dc="east"
				sqlserver="zhostlymysql.com"
				dbi="shopville"
			;;

			*dr.*)
				dc="east"
				sqlserver="doorhostmysql.com"
				dbi="doorhost"
			;;

			*hap.*)
				dc="east"
				sqlserver="happygoatmysql.com"
				if [[ $CNAME == *"custsql-spro-hap"* ]]; then
					dbi=$(echo $CNAME | grep -Po "\b-[a-z]+-[a-z0-9]+" | sed 's/\-spro-/spro\-/g');
				else
					dbi=$(echo $CNAME | cut -f1 -d "." | cut -d "-" -f2 | sed 's/mysql/hap/g');
				fi
			;;

			*fp.*)
				dc="east"
				sqlserver="freepurplesqlmysql"
				dbi="freepurple"
			;;

			*orb.*)
				dc="east"
				sqlserver="orbitatmysql.com"
				dbi=$(echo $CNAME | cut -f1 -d "." | cut -d "-" -f2);
			;;

			*stc.*)
				dc="eastern"
				sqlserver="sitecentralmysql.com"
				dbi="sitecentral"
			;;

			*mb.*)
				dc="east"
				sqlserver="megabazaarmysql.com"
				dbi="megabazaar"
			;;

			*cf.*)
				dc="east"
				sqlserver="campfirehostingmysql.com"
				dbi="shopville"
			;;

			*myp.*)
				dc="west"
				sqlserver="mypapermysql.com"
				if [[ $CNAME == *"custsql-spro-myp"* ]]; then
					dbi=$(echo $CNAME | grep -Po "\b-[a-z]+-[a-z0-9]+" | sed 's/\-spro-/spro\-/g');			
				else
					dbi=$(echo $CNAME | cut -f1 -d "." | cut -d "-" -f2);
				fi
			;;

			*myw.*)
				dc="west"
				sqlserver="mywattmysql.com"
				if [[ $CNAME == *"custsql-spro-myw"* ]]; then
					dbi=$(echo $CNAME | grep -Po "\b-[a-z]+-[a-z0-9]+" | sed 's/\-spro-/spro\-/g');
				else
					dbi=$(echo $CNAME | cut -f1 -d "." | cut -d "-" -f2 | sed 's/mysql/myw/g');
				fi
			;;

			*mnt.*)
				dc="west"
				sqlserver="mynametagmysql.com"
				dbi=$(echo $CNAME | cut -f1 -d "." | cut -d "-" -f2);
			;;

			*wc.*)
				dc="west"
				sqlserver="webcabinsmysql.com"
				dbi=$(echo $CNAME | cut -f1 -d "." | cut -d "-" -f2);
			;;

			*msh.*)
				dc="east"
				sqlserver="meshhostingmysql.com"
				dbi="mesh"
			;;

			*zap.*)
				dc="east"
				sqlserver="zapwebmysql.com"
				dbi=$(echo $CNAME | cut -f1 -d ".");
			;;


			*bl.*)
				dc="west"
				sqlserver="beginlogicmysql.com"
				dbi=$(echo $CNAME | cut -f1 -d "." | cut -d "-" -f2 | sed 's/mysql/bl/g');
			;;

			*cn.*)
				dc="east"
				sqlserver="coastnetmysql.com"
				dbi="coastnet"
			;;

			*cl.*) 
				dc="east"
				sqlserver="cloudlanemysql.com"
				dbi="shopville"
			;;

			*zx.*)
				dc="east"
				sqlserver="zorvexmysql.com"
				dbi="shopville"
			;;

			*twh.*)
				dc="east"
				sqlserver="theirwebhostingmysql.com"
				dbi="twh01-unix"
			;;
		esac
			
		un=$(echo $1 | cut -d "." -f2);
		CNAME=$(dig $un.$sqlserver | grep CNAME | awk '{print $5}');


		if [ -z $dbi ]; then 
			lookup $1
		fi
		}

		lookup $1

		#Determine Mouse Dir

		if [[ $dc == "east" ]]; then
			mouse="mouse"
		else
			mouse="mouse-west"
		fi


		#Let's Grab Some DB Backups
		
		echo "Choose the backup you would like to restore from"
		
		if [ -d "/$mouse/0/$dbi/$dbname" ]; then
			echo "0: "
			echo $(ls -ld /$mouse/0/$dbi/$dbname | awk '{print $6, $7, $8, $9}');
		else
			echo "0: "
			printf "Backup 0 does not exist\n"
		fi

		if [ -d "/$mouse/1/$dbi/$dbname" ]; then
			echo "1: "
			echo $(ls -ld /$mouse/1/$dbi/$dbname | awk '{print $6, $7, $8, $9}');
		else
			echo "1: "
			printf "Backup 1 does not exist\n"
		fi
		
		if [ -d "/$mouse/2/$dbi/$dbname" ]; then
			echo "2: "
			echo $(ls -ld /$mouse/2/$dbi/$dbname | awk '{print $6, $7, $8, $9}');
		else
			echo "2: "
			printf "Backup 2 does not exist\n"
		fi
	
		read number

		if [ $number = "0" ] || [ $number = "1" ] || [ $number = "2" ]; then
        		sleep 0;
		else
        		printf "invalid option"
        		exit 0
		fi
		
		path="/$mouse/$number/$dbi/"
		
		printf "Archiving...";
		cd $path;
		tar czf /home/logins/your-username/database_backups/$2.tar.gz $2 ibdata1 ib_logfile0 ib_logfile1
		printf "Success! Begin part 2."

		
	fi

	else
                printf "Invalid Input\nUsage: $0 pre.username dbname\n"
        fi
else
        printf "Invalid Input\nUsage: $0 pre.username dbname\n"
fi

