#!/bin/bash
cd openapi-spec
for file in *.json; do
	echo $file
	# Replace host in env and cfg api
	sed -e 's/https:\/\/.*\/api\//\https:\/\/{{DT_HOST}}\/api\//g' -i $file

	# Create bruno collections
	node ../convert.js	$file ../specs/$file

	# Replace Authentication
	sed 's/{{apiKey}}/Api-Token {{DT_TOKEN}}/g' -i ../specs/$file
	sed 's/<API Key>/Api-Token {{DT_TOKEN}}/g' -i ../specs/$file

	# Replace Collection Names and remove unneeded bruno environments
	echo $file
	case $file in
	"cluster-v1.json")
		sed 's/Dynatrace Cluster API/Dynatrace Cluster API v1/' -i ../specs/$file
		sed 's/{{baseUrl}}/https:\/\/{{DT_HOST}}\/api\/v1.0\/onpremise/' -i ../specs/$file
		;;
	"cluster-v2.json" )
		sed 's/Dynatrace Cluster API/Dynatrace Cluster API v2/' -i ../specs/$file
		sed 's/{{baseUrl}}/https:\/\/{{DT_HOST}}\/api\/cluster\/v2/' -i ../specs/$file
		;;
	"configuration.json" )
		sed 's/{{baseUrl}}/https:\/\/{{DT_HOST}}\/api\/config\/v1/' -i ../specs/$file
		;;
	"environment-v1.json" )
		sed 's/Dynatrace Environment API/Dynatrace Environment API v1/' -i ../specs/$file
		sed 's/{{baseUrl}}/https:\/\/{{DT_HOST}}\/api\/v1/' -i ../specs/$file
		;;
	"environment-v2.json" )
		sed 's/Dynatrace Environment API/Dynatrace Environment API v2/' -i ../specs/$file
		sed 's/{{baseUrl}}/https:\/\/{{DT_HOST}}\/api\/v2/' -i ../specs/$file
		;;
	esac
	
done
