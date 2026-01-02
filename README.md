# Stadeo Flutter

This is the Flutter project for Stadeo, supporting multiple environments (staging and production).

## Environment Setup

Before running the project, make sure to follow the environment setup below:

1. **Environment Files**

    You must place the following environment files in the same parent directory as the `lib/` folder:

    - `.env.stage`
    - `.env.prod`

    a. rename env.prod & env.stage to -> .env.prod & .env.stage
    b. open file /lib/cores/config/env.dart
    c. comment anything inside EnvStage & EnvProd
    d. run below command:
    `flutter pub run build_runner build`
    or
    `fvm flutter pub run build_runner build`
    e. remove comment inside EnvStage & EnvProd
    f. run command from step `c` again

2. **Running the Project**

Use the following command to run the project for the desired environment:

`sh fvm_run_script.sh [staging | prod] [debug | release]`
or
`sh run_script.sh [staging | prod] [debug | release]`

-`staging` — Runs the app with `.env.stage` -`prod` — Runs the app with `.env.prod`

## Errors

a. if you find error related to JAVA_HOME that not match with your current installed jdk version like below:

ERROR: JAVA_HOME IS SET to an invalid directory: C:\Program Files\OpenLogic\jdk-17.0.8.7-hotspot
Please set the JAVA_HOME variable in your environment to match the location of your Java installation.

b. To change the current JDK, please run and adjust with your installed jdk path: `flutter config --jdk-dir="C:\Program Files\Java\jdk-21"`

3. **Build the Project**

## before build, please do below command

`dart fix --apply --code=unused_import`

Use the following command to run the project for the desired environment:

`sh fvm_build_script.sh [android | ios] [staging | prod] [apk | appbundle]`

-`staging` — Runs the app with `.env.stage` -`prod` — Runs the app with `.env.prod`

## Notes

-Ensure the `.env` files contain all required environment variables.
-The `run_script.sh` script is responsible for configuring the correct environment and launching the project.
