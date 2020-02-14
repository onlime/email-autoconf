# Flask
from flask import request, render_template, make_response
#from flask_assets import Environment, Bundle

# Helper
import flask_helper as flask
from helper.database import Database


app, sentry = flask.create_app()

database = Database(app.config)

# Index
@app.route('/', methods=['GET'])
def index():
    """ Index
    ---
    get:
        summary: Shows a landing page
        tags:
            - Index
        responses:
            200:
                description: Default index page
    """
    return render_template('start.html')

@app.route('/mail/config-v1.1.xml', methods=['GET'])
def autoconfiguration():
    """ Thunderbird Autoconfiguration
    ---
    get:
        summary: Shows the thunderbird Autoconfiguration XML
        tags:
            - Autoconfiguration
        responses:
            200:
                description: Autoconfiguration XML
    """
    address = request.args.get('emailaddress')
    domain = address.split('@')[1]
    username = database.get_username(address)
    display_name = app.config["DEFAULT_DISPLAYNAME"] if app.config["SELECT_DISPLAYNAME"] is None else database.get_displayname(username)

    return render_template(
        'mail/config-v1.1.xml',
        email_provider = email_provider,
        domain = domain,
        display_name = display_name,
        username = username,
        imap_server = app.config["IMAP_SERVER"]["HOSTNAME"],
        imap_port = app.config["IMAP_SERVER"]["PORT"],
        imap_ssl = app.config["IMAP_SERVER"]["SSL"],
        pop3_server = app.config["POP3_SERVER"]["HOSTNAME"],
        pop3_port = app.config["POP3_SERVER"]["PORT"],
        POP3_ssl = app.config["POP3_SERVER"]["SSL"],
        smtp_server = app.config["SMTP_SERVER"]["HOSTNAME"],
        smtp_port = app.config["SMTP_SERVER"]["PORT"],
        smtp_ssl = app.config["SMTP_SERVER"]["SSL"]
    )

@app.route('/Autodiscover/Autodiscover.xml', methods=['GET'])
def autoconfiguration():
    """ Outlook Autoconfiguration
    ---
    get:
        summary: Shows the Outlook Autoconfiguration XML
        tags:
            - Autoconfiguration
        responses:
            200:
                description: Autoconfiguration XML
    """
    address = request.args.get('emailaddress')
    username = database.get_username(address)
    display_name = app.config["DEFAULT_DISPLAYNAME"] if app.config["SELECT_DISPLAYNAME"] is None else database.get_displayname(username)

    return render_template(
        'Autodiscover/Autodiscover.xml',
        display_name = display_name,
        username = username,
        imap_server = app.config["IMAP_SERVER"]["HOSTNAME"],
        imap_port = app.config["IMAP_SERVER"]["PORT"],
        imap_ssl = app.config["IMAP_SERVER"]["SSL"],
        smtp_server = app.config["SMTP_SERVER"]["HOSTNAME"],
        smtp_port = app.config["SMTP_SERVER"]["PORT"],
        smtp_ssl = app.config["SMTP_SERVER"]["SSL"]
    )

@app.route('/email.mobileconfig', methods=['GET'])
def autoconfiguration():
    """ Mobile Autoconfiguration
    ---
    get:
        summary: Shows the Mobile Autoconfiguration XML
        tags:
            - Autoconfiguration
        responses:
            200:
                description: Autoconfiguration XML
    """
    address = request.args.get('emailaddress')
    username = database.get_username(address)
    display_name = app.config["DEFAULT_DISPLAYNAME"] if app.config["SELECT_DISPLAYNAME"] is None else database.get_displayname(username)

    return render_template(
        'email.mobileconfig',
        email_provider = email_provider,
        display_name = display_name,
        username = username,
        display_name = display_name,
        imap_server = app.config["IMAP_SERVER"]["HOSTNAME"],
        imap_port = app.config["IMAP_SERVER"]["PORT"],
        imap_ssl = app.config["IMAP_SERVER"]["SSL"],
        smtp_server = app.config["SMTP_SERVER"]["HOSTNAME"],
        smtp_port = app.config["SMTP_SERVER"]["PORT"],
        smtp_ssl = app.config["SMTP_SERVER"]["SSL"]
    )
