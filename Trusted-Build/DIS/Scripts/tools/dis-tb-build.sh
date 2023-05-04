#!/bin/bash

#
# (c) Copyright 2023 Swiss Post Ltd.
#

POSTFIX=""

OUTPUT_DIR="dis"
TOOLS_DIR="/tools/"
DATA_DIR="/data/"
LIBS_DIR="/home/baseuser/libs/"

usage() {
  printf "build.sh [-s <mvnsettingsFile>] [-f] [-b <branchName>] [-e <evoting-git-url>] [-c <crypto-primitives-url>] [-o <outputDirectoryName>] [-t <toolsDir>] [-d <dataDirectory>] [-n <npmrcFile> [-h]\n"
  printf "Options:\n"
  printf "f   Flatten builded executables in outputDirectory. Feature not activated by default\n"
  printf "o   outputDirectoryName where builded executables will be put. Default is ${OUTPUT_DIR}\n"
  printf "t   directory where the tools are located. Default is ${TOOLS_DIR}\n"
  printf "d   directory where the output will be put. Default is ${DATA_DIR}\n"
  printf "n   .npmrc file\n"
  printf "v   version of dependency\n"
  exit 0
}

while getopts ":s:f:o:ht:d:n:v:" arg; do
  case $arg in
    s) MVN_SETTINGS="-s ${OPTARG}"
      ;;
    f) POSTFIX="-${HOSTNAME}"
	     FLATTEN="-f";
      ;;
    o) OUTPUT_DIR=${OPTARG}
      ;;
    t) TOOLS_DIR=${OPTARG}
      ;;
    d) DATA_DIR=${OPTARG}
      ;;
    n) NPMRC_FILE=${OPTARG}
      cp ${NPMRC_FILE} ~/.npmrc
      ;;
    v) VERSION=${OPTARG}
      ;;
    h) usage
      ;;
    *) # Display help.
      echo "wrong parameters"
      usage
      ;;
  esac
done

echo ""
echo "----------------------------------------------"
echo ""
echo "Installing jar artefacts with following hashes"
find $LIBS_DIR -name "*.jar"  -exec sha256sum {} \;
echo ""
echo "----------------------------------------------"
echo ""

cd data-integration-service

export DIS_HOME=$(pwd)

cd crypto-primitives
if ! mvn ${MVN_SETTINGS} clean install -DskipTests; then
  exit 10
fi

cd ..
cd crypto-primitives-domain
if ! mvn ${MVN_SETTINGS} clean install -DskipTests; then
  exit 10
fi

mvn ${MVN_SETTINGS} install:install-file -Dfile="$LIBS_DIR"/domain-"$VERSION".jar -DpomFile="$LIBS_DIR"/domain-"$VERSION".pom
mvn ${MVN_SETTINGS} install:install-file -Dfile="$LIBS_DIR"/evoting-dependencies-"$VERSION".pom -DpomFile="$LIBS_DIR"/evoting-dependencies-"$VERSION".pom -Dpackaging=pom
mvn ${MVN_SETTINGS} install:install-file -Dfile="$LIBS_DIR"/evoting-"$VERSION".pom -DpomFile="$LIBS_DIR"/evoting-"$VERSION".pom -Dpackaging=pom
mvn ${MVN_SETTINGS} install:install-file -Dfile="$LIBS_DIR"/cryptolib-"$VERSION".jar -DpomFile="$LIBS_DIR"/cryptolib-"$VERSION".pom

cd ..

if ! mvn ${MVN_SETTINGS} -X clean install -DskipTests; then
  exit 10
fi

cd ${TOOLS_DIR}
./dis-tb-copy-artefacts.sh -s ${DIS_HOME} -d ${DATA_DIR}/${OUTPUT_DIR}${POSTFIX} ${FLATTEN}
