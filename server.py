# Flask
from flask import request, render_template, make_response
#from flask_assets import Environment, Bundle

# Helper
import helper.flask as flask


app, sentry = flask.create_app()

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
    return render_template('templates/index.html')

