#!/bin/sh
##############################################################################
## Maven Wrapper without JAR dependency - Direct download approach
##############################################################################

# Get script directory
PRG="$0"
while [ -h "$PRG" ]; do
    ls=`ls -ld "$PRG"`
    link=`expr "$ls" : '.*-> \(.*\)$'`
    if expr "$link" : '/.*' > /dev/null; then
        PRG="$link"
    else
        PRG=`dirname "$PRG"`"/$link"
    fi
done

PRG_DIR=`cd \`dirname "$PRG"\` && pwd`

# Java check
if [ -n "$JAVA_HOME" ] && [ -x "$JAVA_HOME/bin/java" ]; then
    JAVA="$JAVA_HOME/bin/java"
else
    JAVA="java"
fi

# Maven version from properties
MAVEN_VERSION=3.9.6
MAVEN_BASE_URL=https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven
MAVEN_DIST_URL=${MAVEN_BASE_URL}/${MAVEN_VERSION}/apache-maven-${MAVEN_VERSION}-bin.zip

# Local Maven directory
MAVEN_HOME="${PRG_DIR}/.mvn/maven"
WRAPPER_DIST="${MAVEN_HOME}/dist"

# Download and extract Maven if not present
if [ ! -f "${WRAPPER_DIST}/bin/mvn" ]; then
    echo "Downloading Maven ${MAVEN_VERSION}..."
    
    # Create directories
    mkdir -p "${WRAPPER_DIST}"
    
    # Download
    if command -v curl >/dev/null 2>&1; then
        curl -sL "${MAVEN_DIST_URL}" -o "${MAVEN_HOME}/maven.zip"
    elif command -v wget >/dev/null 2>&1; then
        wget -q "${MAVEN_DIST_URL}" -O "${MAVEN_HOME}/maven.zip"
    else
        echo "ERROR: Need curl or wget to download Maven"
        exit 1
    fi
    
    # Extract
    unzip -q "${MAVEN_HOME}/maven.zip" -d "${WRAPPER_DIST}"
    rm "${MAVEN_HOME}/maven.zip"
    
    echo "Maven downloaded to ${WRAPPER_DIST}"
fi

# Execute Maven
"${WRAPPER_DIST}/bin/mvn" "$@"
