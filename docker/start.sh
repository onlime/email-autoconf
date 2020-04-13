#!/bin/bash

#flask run --host=0.0.0.0
pwd
uwsgi --yaml uwsgi-http.yml --yaml uwsgi-http-instance.yml_example
