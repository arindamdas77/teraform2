#!/bin/bash
apt update -y
apt install -y python3 python3-venv git

cd /home/ubuntu
git clone https://github.com/arindamdas77/awstest.git
cd awstest/flask

python3 -m venv venv
source venv/bin/activate

pip install --upgrade pip
pip install -r requirements.txt
nohup python3 app.py > flask.log 2>&1 &

