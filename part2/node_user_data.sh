#!/bin/bash
apt update -y
apt install -y nodejs npm git

cd /home/ubuntu
git clone https://github.com/arindamdas77/awstest.git
cd awstest/node

npm install
nohup node server.js > node.log 2>&1 &

