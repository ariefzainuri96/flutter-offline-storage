#!/bin/sh

# run script with argument for production
# ./firebase_config.sh prod
# for staging run without argument
# ./firebase_config.sh

# if its not working (for windows user), you can just copy paste the
# flutterfire config command directly
if [ $1 == 'prod' ]; then
# PROD block
    # TODO: // change to prod firebase project
    flutterfire configure -p stadeo-nfl-production  -i com.stadeo.app -a com.stadeo.app
else 
# STAGING block
    flutterfire configure -p stadeo-nfl-dev  -i com.stadeo.app-dev -a com.stadeo.app.dev
fi