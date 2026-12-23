import re

import pymysql


class Database(object):
    """
    The Database object represents the connection to the database

    Args:
        config (dict): This is the Flask config object

    Attributes:
        config (dict): Variable where config is stored
    """

    def __init__(self, config: dict, logger: object):
        self.config = config
        self.logger = logger

        if config["DB_TYPE"] == 'mysql':  # pragma: no cover
            self.connect_mysql()

    def connect_mysql(self):
        """Connects to the specified MySQL database
        """
        self.logger.debug('Connecting to MySQL DB "{}" on "{}"'.format(self.config["DB_NAME"], self.config["DB_HOST"]))
        self.db = pymysql.connect(
            host=self.config['DB_HOST'],
            port=int(self.config['DB_PORT']),
            user=self.config['DB_USER'],
            passwd=self.config['DB_PASSWORD'],
            database=self.config['DB_NAME'],
        )
        self.cursor = self.db.cursor()

    def close(self):
        """Closes the database connection"""
        if hasattr(self, "cursor") and self.cursor:
                self.cursor.close()
        if hasattr(self, "db") and self.db:
                self.db.close()

    def __enter__(self):
        return self

    def __exit__(self, exc_type, exc_value, traceback):
        self.close()

    def build_query(self, query: str, address: str, username: str = None):
        """Replaces the placeholders of a configured SELECT query with escaped values

        All placeholders are replaced in a single pass, so that a placeholder inside an already
        inserted value (e.g. an email address containing `%a`) is never replaced again. Doing this
        in consecutive passes allows SQL injection.

        Args:
            query (str): The query which may contain the placeholders `%a` (address) and `%u` (username)
            address (str): The value for `%a`
            username (str): The value for `%u`, which is left untouched if `None`

        Returns:
            str: The query with all placeholders replaced
        """
        values = {'%a': self.db.escape(address)}
        if username is not None:
            values['%u'] = self.db.escape(username)
        return re.sub('%[au]', lambda match: values.get(match.group(0), match.group(0)), query)

    def get_username(self, address: str, default_address: str = None):
        """Gets the user name from the database

        Args:
            address (str): The address for which the username is looked up

        Returns:
            str: The username which matches the address
        """
        if self.config["SELECT_USERNAME"] is None:
            result = default_address or address
            self.logger.debug('Fetching username is disabled. Returning "{}" as username.'.format(result))
            return result

        self.logger.debug('Get username for "{}"'.format(address))
        query = self.build_query(self.config["SELECT_USERNAME"], address)
        self.logger.debug(query)
        self.cursor.execute(query)
        username = self.cursor.fetchone()
        if username is None:  # pragma: no cover
            self.logger.info('Did not find the username for address "{}". Returning address "{}"'.format(address, address))
            return address
        else:
            self.logger.debug('Found username "{}" for "{}"'.format(username[0], address))
            return username[0]

    def get_displayname(self, address: str, username: str):
        """Gets the display name from the database

        Args:
            address (str): The address for which the display name is looked up
            username (str): The username for which the display name is looked up

        Returns:
            str: The username which matches the address and/or the username
        """
        if self.config["SELECT_DISPLAY_NAME"] is None:
            self.logger.debug('Fetching display name is disabled. Returning "{}" as display name.'.format(address))
            return address

        self.logger.debug('Get display name for address "{}" and/or username "{}"'.format(address, username))
        query = self.build_query(self.config["SELECT_DISPLAY_NAME"], address, username)
        self.logger.debug(query)
        self.cursor.execute(query)

        display_name = self.cursor.fetchone()
        if display_name is None:  # pragma: no cover
            self.logger.info(
                'Did not find the display name for address "{}" and/or username "{}". Returning address "{}"'.format(
                    address, username, address
                )
            )
            return address
        else:
            self.logger.debug(
                'Found display name "{}" for address "{}" and/or username "{}"'.format(display_name[0], address, username)
            )
            return display_name[0]
