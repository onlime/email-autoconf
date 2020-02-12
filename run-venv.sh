#!/usr/bin/env bash

. venv/bin/activate
#export FLASK_APP=hello.py
export FLASK_APP=server.py
export FLASK_DEBUG=1
export FLASK_RUN_PORT=8443
flask run
