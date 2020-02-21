from mysql import connector

class Database (object):
    """
    The Database object represents the connection to the database

    Args:
        config (dict): This is the Flask config object

    Attributes:
        config (dict): Variable where config is stored
    """

    def __init__(self, config: dict):
        self.config = config

        if config["DB_TYPE"] == 'mysql':
            self.connect_mysql()


    def connect_mysql(self):
        """Connects to the specified MySQL database
        """
        self.db = connector.connect(
            host=self.config["DB_HOST"],
            port=self.config["DB_PORT"],
            user=self.config["DB_USER"],
            passwd=self.config["DB_PASSWORD"],
            database=self.config["DB_NAME"]
        )
        self.cursor = self.db.cursor(buffered=True)

    def escape_string(self, string: str):
        """Escapes a string to not harm the database

        Args:
            string (str): String to be escaped

        Returns:
            str: The escaped string
        """
        return self.db.converter.escape(string)

    def get_username(self, address: str):
        """Gets the user name from the database

        Args:
            address (str): The address for which the username is looked up

        Returns:
            str: The username which matches the address
        """
        escaped_address = self.escape_string(address)
        query = self.config["SELECT_USERNAME"].replace('%a', escaped_address)
        self.cursor.execute(query)
        username = self.cursor.fetchone()

        return address if username is None else username[0]

    def get_displayname(self, address: str, username: str):
        """Gets the display name from the database

        Args:
            address (str): The address for which the display name is looked up
            username (str): The username for which the display name is looked up

        Returns:
            str: The username which matches the address and/or the username
        """
        if self.config["SELECT_DISPLAY_NAME"] is None:
            return address
        
        escaped_address = self.escape_string(address)
        query = self.config["SELECT_DISPLAY_NAME"].replace('%u', username).replace('%a', escaped_address)
        response = self.cursor.execute(query)

        display_name = response.fetchone()[0]

        return address if display_name is None else display_name
