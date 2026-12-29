#!/usr/bin/python2.7
import subprocess
import os

# Grab a list of mailboxes
mailboxes = subprocess.Popen('ls | grep "@"', shell=True, stdout=subprocess.PIPE)
(mailboxes,err) = mailboxes.communicate()
mblist = mailboxes.split('\n')
mblist.pop()

# Grab a list of ifboxes
ifboxes = subprocess.Popen('ls | grep "_if"', shell=True, stdout=subprocess.PIPE)
(output,err) = ifboxes.communicate()
iflist = output.split('\n')
iflist.pop()

# Finds the number of ifboxes in directory
numiflist = len(iflist)
if numiflist > 0:
	for box in iflist:
		username = box.split('_')[0]
		print username,
		matches = [s for s in mblist if username in s]
		print matches
		numofmatches = len(matches)
		if numofmatches == 1:
			synk = 'rsync -azPh {0}/ {1}/'.format(box, matches[0])
			print synk
			os.system(synk)
		# If more than one match was found we will need to dig further
		elif numofmatches > 1:
			print "Found more than 1 username searching for correct one."
			mailsearch = subprocess.Popen('grep -r "Envelope-to:" '+box+' | cut -d" " -f2 | sed "s, ,,g" | grep "@" | sort | uniq -c', shell=True, stdout=subprocess.PIPE)
			(mbc,err) = mailsearch.communicate()
			mb = mbc.split()
			crtmb = mb[-1]
			synk = 'rsync -azPh {0}/ {1}/'.format(box, crtmb)
			print synk
			os.system(synk)
		elif numofmatches == 0:
			print "No matches found for ifbox will be skipping {}..".format(box)
		else:
			print "Not sure what you did to trigger me but somethings wrong."
else:
	print "There are no ifboxes here!"
