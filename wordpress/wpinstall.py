#!/usr/bin/python2.7

import tarfile
import shutil
import os
import random
import string

cwd = os.getcwd()
cwditems = cwd.split('/')


# Generate DB Number
dbnumber = random.randrange(10000,99999)
# Generate DB Password
N = 8
dbpassword = ''.join(random.choice(string.ascii_uppercase + string.digits) for _ in range(N))
# Generate DB Host
if cwditems[1] == 'storage1':
	fusername = cwditems[4]
	fuserlist = fusername.split('.')
	fuserlistnum = len(fuserlist)
	if fuserlistnum == 2:
		username = fuserlist[1]
		acctext = fuserlist[0]
		if acctext == "qs":
			prop = "quillsupport"
		elif acctext == "zep":
			prop = "zephyrhosting"
		elif acctext == "grm":
			prop = "greenmarble"
		elif acctext == "ntg":
			prop = "nametag"
		elif acctext == "nmh":
			prop = "comma9hosting"
		elif acctext == "pix":
			prop = "pixelster"
		elif acctext == "zh":
			prop = "zhostly"
		elif acctext == "dr":
			prop = "doorhost"
		elif acctext == "hap":
			prop = "happygoat"
		elif acctext == "fp":
			prop = "freepurple"
		elif acctext == "orb":
			prop = "orbitat"
		elif acctext == "stc":
			prop = "sitecentral"
		elif acctext == "pys":
			prop = "parkyoursite"
		elif acctext == "mb":
			prop = "megabazaar"
		elif acctext == "cf":
			prop = "campfirehosting"
		elif acctext == "myp":
			prop = "mypaper"
		elif acctext == "myw":
			prop = "mywatt"
		elif acctext == "mnt":
			prop = "mynametag"
		elif acctext == "wc":
			prop = "webcabins"
		elif acctext == "msh":
			prop = "meshhosting"
		elif acctext == "zap":
			prop = "zapweb"
		elif acctext == "pl":
			prop = "plainhost"
		elif acctext == "st":
			prop = "steadyhosting"
		elif acctext == "nim":
			prop = "nimble"
		elif acctext == "bl":
			prop = "beginlogic"
		elif acctext == "cn":
			prop = "coastnet"
		elif acctext == "cl":
			prop = "cloudlane"
		elif acctext == "vc":
			prop = "vpschain"
		elif acctext == "wfa":
			prop = "webhost4ages"
		elif acctext == "zx":
			prop = "zorvex"
		elif acctext == "twh":
			prop = "theirwebhosting"
		
	elif fuserlistnum == 1:
		prop = "shopville"

	dbhost = username+'.'+prop+'mysql.com'

else:
	print "Couldn't find the username so DB Host was left alone. Please update this on your end."

# Assign DB values
dbname = 'wp_db_'+str(dbnumber)
dbuser = 'wp_user_'+str(dbnumber)
dbpass = str(dbpassword)
dbhost = str(dbhost)

# DB Values
print 'Create DB with the information below'
print 'DB Name:', dbname
print 'DB User:', dbuser
print 'DB Password:', dbpass
print 'DB Host:', dbhost

print "Installing WordPress..."

# Grab the latest wordpress zip file
wptar = tarfile.open('/home/logins/your-username/wordpressinstalls/wordpress-4.8.1.tgz')
# Unzip the file to current directory
wptar.extractall()
# Close
wptar.close()

# Replace function
def replace_words(base_text, database_values):
	for key, val in database_values.items():
		base_text = base_text.replace(key, val)
	return base_text

# Read example config to get the template
exconfig = open('wp-config-sample.php', 'r')
tempconfig = exconfig.read()
exconfig.close()

# Database dictionary
database_values = {
	'database_name_here': dbname,
	'username_here': dbuser,
	'password_here': dbpass,
	'localhost': dbhost,
}

# Replace example info with active info
newconfig = replace_words(tempconfig, database_values)

# Write new values to config file
config = open('wp-config.php', 'w')
config.write(newconfig)
config.close()

# Fixing ownership
os.system('chown -R '+fusername+':www *')

print "If you haven't already please create the database with provided info!"
print "WordPress installation is complete!"
print "Please visit the website to configure the settings."
