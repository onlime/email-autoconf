#!/bin/bash

while ! nc -z db 3306;
do
    echo "waiting for MySQL startup ...";
    sleep 1;
done

# Set permissions for static (to avoid Docker permission problems when generating screen.css)
chown -R email-autoconf:email-autoconf /app/static

#flask run --host=0.0.0.0
uwsgi --yaml uwsgi-http.yml --yaml uwsgi-http-instance.yml
