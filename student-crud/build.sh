#!/bin/bash

echo "======================================"
echo "MAVEN BUILD + TOMCAT DEPLOY SCRIPT"
echo "======================================"

# ===== CONFIG =====
TOMCAT_HOME="/c/Users/Kuda/Documents/apache-tomcat-9.0.113-windows-x64/apache-tomcat-9.0.113"
APP_NAME="student-crud"
WAR_NAME="student-crud.war"

# Convert Windows path for Git Bash
TOMCAT_BIN="$TOMCAT_HOME/bin"

# ===== STOP TOMCAT =====
echo "Stopping Tomcat..."
"$TOMCAT_BIN/shutdown.bat"
sleep 5

# ===== CLEAN TOMCAT CACHE =====
echo "Cleaning Tomcat cache..."
rm -rf "$TOMCAT_HOME/work"
rm -rf "$TOMCAT_HOME/temp"
rm -rf "$TOMCAT_HOME/webapps/$APP_NAME"
rm -f "$TOMCAT_HOME/webapps/$WAR_NAME"

# ===== MAVEN BUILD =====
echo "Building Maven project..."
mvn clean package
if [ $? -ne 0 ]; then
    echo "Maven build FAILED"
    exit 1
fi

# ===== DEPLOY WAR =====
echo "Deploying WAR to Tomcat..."
cp -f "target/$WAR_NAME" "$TOMCAT_HOME/webapps/"

# ===== START TOMCAT =====
echo "Starting Tomcat..."
"$TOMCAT_BIN/startup.bat"

echo "======================================"
echo "DONE!"
echo "Open in browser: http://localhost:8080/$APP_NAME/hello"
echo "======================================"
