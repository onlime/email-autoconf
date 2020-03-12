# Flask
from flask import request, render_template, make_response
from flask_assets import Environment, Bundle

# Helper
import flask_helper as flask
from helper.database import Database
from helper.views import Views
from xmltodict import parse

from uuid import uuid4

app = flask.create_app()

database = Database(app.config, app.logger)
views = Views(app.config)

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
    assets = Environment(app)
    less = Bundle('css/normalize.css', 'css/layout.css', 'css/common.css',
        filters='cssmin', output='screen.css')
    assets.register('css_all', less)
    return render_template('landing.html')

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
    if address is None:
        # Outlook may request /mail/config-v1.1.xml without emailaddress GET param
        xml_data = request.data.decode('UTF-8')
        address = parse(xml_data)['Autodiscover']['Request']['EMailAddress']
    if address is None:
        return 'No emailaddress request param provided.', 400
    if '@' not in address:
        return 'No address in request.', 400
    username = database.get_username(address, '%EMAILADDRESS%')
    display_name = database.get_displayname(address, username)

    response = make_response(views.render_view('config-v1.1.xml.j2', address, username, display_name))
    response.headers["Content-Type"] = "application/xml"
    return response


@app.route('/Autodiscover/Autodiscover.xml', methods=['POST'])
@app.route('/autodiscover/autodiscover.xml', methods=['POST'])
def autodiscover():
    """ Outlook Autoconfiguration
    ---
    post:
        summary: Shows the Outlook Autodiscover XML
        tags:
            - Autodiscover
        responses:
            200:
                description: Autodiscover XML
    """
    xml_data = request.data.decode('UTF-8')
    address = parse(xml_data)['Autodiscover']['Request']['EMailAddress']
    if '@' not in address:
        return 'No address in request.', 400
    username = database.get_username(address)
    display_name = database.get_displayname(address, username)

    response = make_response(views.render_view('Autodiscover.xml.j2', address, username, display_name))
    response.headers["Content-Type"] = "application/xml"
    return response
    

@app.route('/email.mobileconfig', methods=['GET'])
def mobileconf():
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
    address = request.args.get('email')
    if '@' not in address:
        return 'No address in request.', 400
    username = database.get_username(address)
    display_name = database.get_displayname(address, username)
    uuid = str(uuid4())

    response = make_response(views.render_view('email.mobileconfig.j2', address, username, display_name, uuid))
    response.headers["Content-Type"] = "application/xml"
    return response
