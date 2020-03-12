#!/bin/bash

while ! nc -z db 3306;
do
    echo "waiting for MySQL startup ...";
    sleep 1;
done

#flask run --host=0.0.0.0
uwsgi --yaml uwsgi-http.yml --yaml uwsgi-http-instance.yml
