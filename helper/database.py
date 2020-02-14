from mysql import connector

class Database (object):

    def __init__(self, config: object):
        self.config = config

        if config["DB_TYOE"] == 'mysql':
            self.connect_mysql()


    def connect_mysql(self):
        self.db = connector.connect(
            host=self.config["DB_HOST"],
            user=self.config["DB_USER"],
            passwd=self.config["DB_PASSWORD"],
            database=self.config["DB_NAME"]
        )
        self.cursor = self.db.cursor()


    def get_username(self, address: str):
        escaped_address = self.db._cmysql.escape_string(address)
        query = self.config["SELECT_USERNAME"].replace('%a', escaped_address)
        response = self.cursor.execute(query)

        username = response.fetchone()[0]

        return self.config["DEFAULT_USERNAME"] if username is None else username

    def get_displayname(self, username):
        query = self.config["SELECT_DISPLAYNAME"].replace('%u', username)
        response = self.cursor.execute(query)

        display_name = response.fetchone()[0]

        return self.config["DEFAULT_DISPLAYNAME"] if display_name is None else display_name
