# TODO make this a perl script. Will be a better option due to the speed of Perl.

function maildupchk()
{
	if [[ $(pwd) =~ ^\/home[1-9]\/[a-z0-9]+\/mail\/[a-z0-9]+\.[a-z]+\/[a-z0-9\.]+$ ]]; then

		find . -type d -iname "cur" -print0 | while read -d '' -r dir; do folder=$(echo "${dir}" | cut -d'/' -f2); echo "#$(echo $folder | tr [a-z] [A-Z])"; echo "Duplicate Count: $(find "$folder" -path './cur/*' -o -path './new/*' -o -path './tmp/*' -o -path '*' ! -iname "*dovecot*" -type f ! -empty -exec md5sum {} \; | sort -k1,1 | uniq -w 32 -c | grep -P '[2-9] [a-z0-9]{32} .*' | wc -l)"; done

	else
		echo "Run from inside mailbox directory."
	fi
}


function deldupes()
{
	if [[ $(pwd) =~ ^\/home[1-9]\/[a-z0-9]+\/mail\/[a-z0-9]+\.[a-z]+\/[a-z0-9\.]+$ ]]; then

		find . -type d -iname "cur" -print0 | while read -d '' -r dir; do folder=$(echo "${dir}" | cut -d'/' -f2); find "$folder" -path './cur/*' -o -path './new/*' -o -path './tmp/*' -o -path '*' ! -iname "*dovecot*" -type f ! -empty -exec md5sum {} \; | sort -k1,1 | uniq -w 32 -c | grep -P '[2-9] [a-z0-9]{32} .*' | cut -d' ' -f10- | sed 's/ /\\ /g' | xargs rm -f; done

	else
		echo "Run from inside mailbox directory."
	fi
}
