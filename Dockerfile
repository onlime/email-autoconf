FROM python:3.13-trixie
# FROM --platform=linux/amd64 python:3.13-trixie

ENV PYTHONDONTWRITEBYTECODE=1

RUN apt-get update \
    && apt-get install -y --no-install-recommends netcat-openbsd lsb-release curl gpgv

# Install percona-server-client (instead of Debian's default-mysql-client)
# see https://docs.percona.com/percona-server/8.4/apt-repo.html
# (mysql_config_editor is part of libperconaserverclient22-dev package)
RUN curl -O https://repo.percona.com/apt/percona-release_latest.generic_all.deb \
  && dpkg -i percona-release_latest.generic_all.deb \
  && percona-release setup ps-84-lts \
  && rm -f percona-release_latest.generic_all.deb
RUN apt-get update \
    && apt-get install -q -y --no-install-recommends \
        percona-server-client libperconaserverclient22-dev \
    && rm -rf /var/lib/apt/lists/*

RUN touch /var/log/uwsgi-req.log /var/log/uwsgi-err.log

RUN adduser email-autoconf --home /app --system --disabled-password --group \
    && chown email-autoconf /app /var/log/uwsgi-req.log /var/log/uwsgi-err.log

WORKDIR /app

COPY requirements.txt ./

RUN pip install --upgrade pip \
  && pip install --no-cache-dir -r requirements.txt \
  && pip install --no-cache-dir coverage

ADD . /app/

RUN /app/docker/build.sh

USER email-autoconf

EXPOSE 8080

# Only set these Flask env vars, if running `flask run --host=0.0.0.0` in docker/start.sh
# ENV FLASK_APP=server.py FLASK_DEBUG=1 FLASK_RUN_PORT=8090

CMD [ "/app/docker/start.sh" ]
