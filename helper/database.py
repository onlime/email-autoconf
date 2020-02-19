from mysql import connector

class Database (object):

    def __init__(self, config: object):
        self.config = config

        if config["DB_TYPE"] == 'mysql':
            self.connect_mysql()


    def connect_mysql(self):
        self.db = connector.connect(
            host=self.config["DB_HOST"],
            port=self.config["DB_PORT"],
            user=self.config["DB_USER"],
            passwd=self.config["DB_PASSWORD"],
            database=self.config["DB_NAME"]
        )
        self.cursor = self.db.cursor(buffered=True)

    def escape_string(self, string: str):
        return self.db.converter.escape(string)

    def get_username(self, address: str):
        escaped_address = self.escape_string(address)
        query = self.config["SELECT_USERNAME"].replace('%a', escaped_address)
        self.cursor.execute(query)
        username = self.cursor.fetchone()

        return address if username is None else username[0]

    def get_displayname(self, address: str, username: str):
        if self.config["SELECT_DISPLAY_NAME"] is None:
            return address
        
        escaped_address = self.escape_string(address)
        query = self.config["SELECT_DISPLAY_NAME"].replace('%u', username).replace('%a', escaped_address)
        response = self.cursor.execute(query)

        display_name = response.fetchone()[0]

        return address if display_name is None else display_name
