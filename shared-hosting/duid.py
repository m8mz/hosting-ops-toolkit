#!/usr/bin/python2.7
import subprocess
import os
import time
import sys

def main():
        # Checks if info was submitted as an argument
        # If not send as an argument then will ask for information
        try:
                username = sys.argv[1]
        except IndexError:
                print "error no username."
                username = raw_input('Username: ')
        try:
                duid = sys.argv[2]
        except IndexError:
                print "error no duid."
                duid = raw_input('DUID: ')
        # Starts to find the bucket associated with account
        bucket = subprocess.Popen("userdir " + username + " | grep Bucket | awk {'print $3'}", shell=True, stdout=subprocess.PIPE)
        (bucket, err) = bucket.communicate()
        bucket = bucket.replace("\n", "")
        print err

        # Creates the path after receiving the bucket
        directory = '/home/users/web/'+bucket+'/DeletedUser-['+duid+']/'
        conf = '/home/users/conf/'+bucket+'/DeletedUser-['+duid+']/'
        mail = '/home/users/mail/'+bucket+'/DeletedUser-['+duid+']/'

        # Here is the check to see if the paths exist
        checkdir = os.path.isdir(directory)
        checkconf = os.path.isdir(conf)
        checkmail = os.path.isdir(mail)

        # Display Information on whether the content exists or not
        # WEB DIRECTORY
        if checkdir == True:
                print "Website(s):", directory
        elif checkdir == False:
                print "\tWebsite Files No Longer Available!"
        # DATABASE DIRECTORY
        if checkconf == True:
                print "Database(s):", conf
        elif checkconf == False:
                print "\tDatabase(s) No Longer Available!"
        # MAIL DIRECTORY
        if checkmail == True:
                print "Mailboxe(s):", mail
        elif checkmail == False:
                print "\tMailboxe(s) No Longer Available!"
        print ""
if __name__ == "__main__":
        main()
