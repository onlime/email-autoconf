# Documentation

[[_TOC_]]

## Configuration

It is possible to configure email-autoconf within the file `instance/settings.py` or with environment variables. See `instance/settings.py_example` for an example configuration.

Environment variables could be handed over if you add them in front of the `uwsgi` command, like this:

```bash
$ SMTP_SERVER=smtp.example.com uwsgi --yaml uwsgi-http.yml --yaml uwsgi-http-instance.yml
```

Settings for the uWSGI instance could be done in a `.yml` file which you then use in the start command. We recommend to consult the documentation on [Configuring uWSGI](https://uwsgi-docs.readthedocs.io/en/latest/Configuration.html) for more details about the uWSGI configuration.

### Parameters

* `DEBUG`: Default `True`; Only for the flask runner. (Could only be configured in  `instance/settings.py`)
* `LOG_LEVEL`: Default `debug`; Possible values: `CRITICAL`, `ERROR`, `WARNING`, `INFO`, `DEBUG`
* `LOG_DIR`: Default `/tmp`; Directory where to store the log file
* `APPLICATION_LOG`: Default `LOG_DIR + '/email-autoconf.log'`; Log file path. (Could only be configured in  `instance/settings.py`)
* `SENTRY_CONFIG`: Defaults to use the following environment variables: (Could only be configured as one in `instance/settings.py`) See config in `config/settings.py`)
* `SENTRY_ENABLED`: Default `False`; To enable use `1` in environment Variable (Only as environment variable)
* `SENTRY_DSN`: Default: `None`; DSN URL for your Sentry project (Only as environment variable)
* `SENTRY_ENV`: Default: `dev`; Sentry environment to push exceptions to (Only as environment variable)
* `DB_TYPE`: Default: `none`; Possible values: `none`, `mysql`
* `DB_HOST`: Default: `127.0.0.1`; Hostname/IP of the database server
* `DB_PORT`: Default: `3306`; Port of the DB server
* `DB_NAME`: Default: `email-autoconf`; Name of the DB to use
* `DB_USER`: Default: `root`; Database user
* `DB_PASS`: Default: empty; Password for the DB user
* `SELECT_USERNAME`: Default: `None`; Select query to get the username. `%a` will be replaced by the requesting email address. No DB query will be executed if `None`. (Example see `instance/settings.py_example`)
* `SELECT_DISPLAY_NAME`: Default: `None`; Select query to get the display name. `%a` will be replaced by the requesting email address. `%u` will be replaced by the username. No DB query will be executed if `None`. (Example see `instance/settings.py_example`)
* `IMAP_SERVER_HOSTNAME`: IMAP server hostname to be used.
* `IMAP_SERVER_PORT`: Default: `993`; IMAP server port to be used.
* `IMAP_SERVER_SSL`: Default: `True`; Use `SSL/TLS` if True otherwise it uses `STARTTLS`.
* `POP3_SERVER_HOSTNAME`: POP3 server hostname to be used.
* `POP3_SERVER_PORT`: Default: `995`; POP3 server port to be used.
* `POP3_SERVER_SSL`: Default: `True`; Use `SSL/TLS` if True otherwise it uses `STARTTLS`.
* `SMTP_SERVER_HOSTNAME`: SMTP server hostname to be used.
* `SMTP_SERVER_PORT`: Default: `465`; SMTP server port to be used.
* `SMTP_SERVER_SSL`: Default: `True`; Use `SSL/TLS` if True otherwise it uses `STARTTLS`.
* `SMTP_GLOBAL_PREFERRED`: Default: `False`; Whether the SMTP server should be used as preferred server on the client or not.
* `EMAIL_PROVIDER`: Default: `example.com`; Name/Domain of the email provider.


## Reverse Proxy

To simplify SSL handling and protect the uWSGI server, we strongly recommend to use some sort of reverse proxy in front of email-autoconf. Below you can find config examples for Apache and Nginx.

### Apache

In Apache the modules `proxy` and [`proxy_uwsgi`](https://httpd.apache.org/docs/trunk/mod/mod_proxy_uwsgi.html) has to be enabled.

```bash
$ a2enmod proxy_uwsgi
```

Apache vitual hosts to proxy requests to the email-autoconf uWSGI server could look like this:

```apache
<VirtualHost *:80>
    ServerName autoconfig.example.com
    ServerAlias autoconfig.*
    ServerAlias maildiscovery.example.com maildiscovery.*
    ServerAlias autodiscover.example.com autodiscover.*
    ErrorLog ${APACHE_LOG_DIR}/email_autoconf_error.log
    CustomLog ${APACHE_LOG_DIR}/email_autoconf_access.log combined
    ServerAdmin hostmaster@example.com
    
    ProxyPass / uwsgi://127.0.0.1:8080/
</VirtualHost>

<VirtualHost *:443>
    ServerName autoconfig.example.com
    ServerAlias autoconfig.*
    ServerAlias maildiscovery.example.com maildiscovery.*
    ServerAlias autodiscover.example.com autodiscover.*
    SSLEngine on
    SSLCertificateKeyFile /etc/letsencrypt/live/maildiscovery.example.com/privkey.pem
    SSLCertificateFile /etc/letsencrypt/live/maildiscovery.example.com/fullchain.pem
    ErrorLog ${APACHE_LOG_DIR}/email_autoconf_error.log
    CustomLog ${APACHE_LOG_DIR}/email_autoconf_access.log combined
    ServerAdmin hostmaster@example.com
    
    ProxyPass / uwsgi://127.0.0.1:8080/
</VirtualHost>
```


### Nginx

For Nginx a config like this should work:

```nginx
server {
    listen 80;
    server_name autoconfig.example.com autoconfig.* maildiscovery.* autodiscovery.* autodiscover.*;

    root /var/www/;

    location / {
        proxy_pass http://127.0.0.1:8080/;
    }
}

server {
    listen 443 ssl;
    server_name autoconfig.example.com autoconfig.* maildiscovery.* autodiscovery.* autodiscover.*;

    ssl_certificate_key /etc/letsencrypt/live/maildiscovery.example.com/privkey.pem;
    ssl_certificate /etc/letsencrypt/live/maildiscovery.example.com/fullchain.pem;
    ssl_protocols TLSv1.2 TLSv1.3;

    location / {
        proxy_pass http://127.0.0.1:8080/;
    }
}
```

## Docker

It is also possible to run email-autoconf as Docker container. Be aware that this scenario is not fully tested!

To run this in a Docker container you need the following steps:

1. Build the Docker image: `docker-compose build`
2. Run the image with the needed environment variables:
```bash
$ docker run -d -e IMAP_SERVER_HOSTNAME=imap.example.com -e POP3_SERVER_HOSTNAME=pop.example.com -e SMTP_SERVER_HOSTNAME=smtp.example.com -p 8080:8080 --name email-autoconf email-autoconf
```
3. Test it with curl: `curl localhost:8080/mail/config-v1.1.xml?emailaddress=testaddress@example.com`

You can also configure a docker instance by binding the instance folder to it. For this, please add your config to `instance/settings.py` like described in the [README](../README.md). Now you can run the container with this command:

```bash
$ docker run -d -v $(pwd)/instance:/app/instance -p 8080:8080 --name email-autoconf email-autoconf
```
