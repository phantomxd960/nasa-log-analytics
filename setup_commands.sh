#!/bin/bash

# ==========================================
# NASA Log Analytics Project Setup Script
# Environment: WSL Ubuntu
# Tools: Hadoop, Hive, MongoDB, PostgreSQL
# ==========================================

echo "Updating system packages..."
sudo apt update

echo "Installing Java..."
sudo apt install -y openjdk-8-jdk

echo "Installing PostgreSQL..."
sudo apt install -y postgresql postgresql-contrib

echo "Installing MongoDB (already configured repo assumed)..."
sudo apt install -y mongodb-org

echo "Starting PostgreSQL..."
sudo service postgresql start

echo "Starting MongoDB..."
sudo systemctl start mongod

echo "Exporting Hadoop/Hive paths..."
echo 'export JAVA_HOME=/usr/lib/jvm/java-8-openjdk-amd64' >> ~/.bashrc
echo 'export HADOOP_HOME=$HOME/hadoop' >> ~/.bashrc
echo 'export HIVE_HOME=$HOME/hive' >> ~/.bashrc
echo 'export PATH=$PATH:$HADOOP_HOME/bin:$HADOOP_HOME/sbin:$HIVE_HOME/bin' >> ~/.bashrc

source ~/.bashrc

echo "Starting Hadoop DFS..."
start-dfs.sh

echo "Check Java:"
java -version

echo "Check Hadoop:"
hadoop version

echo "Check Hive:"
hive --version

echo "Check MongoDB:"
mongosh --version

echo "Check PostgreSQL:"
psql --version

echo "Setup complete."