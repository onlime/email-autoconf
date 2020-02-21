from os import path
from git import Repo
from flask import Flask

def create_app(settings_override=None):
    """
    Create a Flask application using the app factory pattern.

    Returns:
        object: Flask app
    """
    app = Flask(__name__, instance_relative_config=True)

    app.config.from_object('config.settings')
    app.config.from_pyfile('settings.py', silent=True)

    if settings_override: # pragma: no cover
        app.config.update(settings_override)

    app.logger.setLevel(app.config['LOG_LEVEL'])

    return app
