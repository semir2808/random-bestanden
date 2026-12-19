#!/bin/bash

werkmap="/home/examen/analyse"
rapport="analyse_rapport.log"
logbron="/var/log/syslog"
exportFile=""
gebruikerInput=""

function titel {
	tput setaf 3
	echo ""
	echo ""
	echo "-----------------------"
	echo ""
	echo "  SYSLOG ANALYSE TOOL  "
	echo ""
	echo "-----------------------"
	echo ""
	echo ""
	tput sgr0
} #werkt

function pauze {
	while [ "1" = "1" ]
	do
		read -n 1 -p "Druk op c om verder te gaan: " gebruikerInput
		if [ "$gebruikerInput" = "c" ]
		then
			echo ""
			echo "verdergaan... "
			break
		else
			echo ""
			echo "fout"
		fi
	done
} #werkt

function menu {
	echo "maak een keuze: "
	echo "1: snelle analyse"
	echo "2: laatste analyse bekijken"
	echo "3: Analyse exporteren"
	echo "x: Afsluiten"
	read -p "uw keuze: " gebruikerInput
	case "$gebruikerInput" in
		"1")
			echo ""
			echo "--------------"
			echo ""
			echo "SNELLE ANALYSE"
			echo ""
			echo "--------------"
			echo ""
			echo "analyseren van: $werkmap/syslog-copy"
			echo ""
			echo "===ERROR===" >> "$werkmap/$rapport"
			grep "error" "$werkmap/syslog-copy" >> "$werkmap/$rapport"
			echo "rapport ($werkmap/$rapport ) klaar voor inzage"
			pauze
			;;
		"2")
			echo ""
			echo "----------------"
			echo ""
			echo "ANALYSE BEKIJKEN"
			echo ""
			echo "----------------"
			echo ""
			echo "openen: $rapport"
			pauze
			less "$werkmap/$rapport"
			pauze
			;;
		"3")
			echo ""
			echo "------------------"
			echo ""
			echo "ANALYSE EXPORTEREN"
			echo ""
			echo "------------------"
			echo ""

			tar cvfz analyse_export.tar.gz "$werkmap/$rapport"
			echo "file exporteren gelukt! file analyse_export.tar.gz aangemaakt"
			pauze
			;;
		"x")
			titel
			echo "Script sluit nu af!"
			;;
		*)
			echo "fout!"
			;;
	esac
}

#main programma
#----------------

clear
titel
echo "Eerste abalyse van syslog voor probleemdetectie"
mkdir "$werkmap"
cp "$logbron" "$werkmap/syslog-copy"
touch "$werkmap/$rapport"
echo "logbestand nu in gebruik: "
echo "$werkmap/syslog-copy"
echo "werkmap in gebruik: "
echo "$werkmap"

pauze

while [ "1" = "1" ]
do
	clear
	titel
	menu
	if [ "$gebruikerInput" = "x" ]
	then
		break
	fi
done


