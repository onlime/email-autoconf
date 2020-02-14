# Flask
from flask import request, render_template, make_response
#from flask_assets import Environment, Bundle

# Helper
import helper.flask as flask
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
    # TODO: The template could currently not be found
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
    username = database.get_username(address)

