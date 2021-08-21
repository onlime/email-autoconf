# email-autoconf: Simple configuration of your email clients

email-autoconf is a Python package to provide a simple but feature-rich way to automatically configure your customers email client.
email-autoconf supports two work modes. One is with a database in which it can lookup usernames and display names and the other is without a database.

## QUICKSTART

1. Check out the repository `git clone ...` 
2. Create the venv with `python3 -m venv venv`
2. Activate the venv with `. venv/bin/activate`
3. Install required Python modules: `pip install -r requirements.txt`
4. Copy the example config in `instance/settings.py_example` to `instance/settings.py` and edit it to match your needs:
    1. Enter DB settings if needed otherwise comment it out.
    2. Adjust the SQL query or comment it out if one or both aren't needed.
    3. Change the server names to reflect your mail system
    4. Change the provider setting to whatever you need.
5. Run the instance with `uwsgi --yaml uwsgi-http.yml --yaml uwsgi-http-instance.yml`
6. Try it with `curl localhost:8080/mail/config-v1.1.xml?emailaddress=testaddress@example.com`

We recommend to use an Apache or Nginx in front of this uWSGI server for example to provide HTTPS support.

See [Documentation](docs/documentation.md) for more information.

## About email-autoconf

The project is hosted on [GitLab](https://gitlab.com/onlime/email-autoconf).
Please use the project's [issue tracker](https://gitlab.com/onlime/email-autoconf/issues) if you find bugs.

email-autoconf was written by [Philip Iezzi @piezzi](https://gitlab.com/piezzi) and [Martin Wittwer @wittwer-it](https://gitlab.com/wittwer-it) for [Onlime GmbH](https://www.onlime.ch).