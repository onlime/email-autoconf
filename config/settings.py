DEBUG = True
LOG_LEVEL = 'DEBUG'  # CRITICAL / ERROR / WARNING / INFO / DEBUG
LOG_DIR = '/tmp'
APPLICATION_LOG = LOG_DIR + '/email-autoconf.log'
SENTRY_CONFIG = {
    'dsn': 'https://******@sentry.io/1229318',
    'environment': 'dev'
}

DB_TYPE = 'mysql'
DB_HOST = 'db'
DB_NAME = 'email-autoconf'
DB_USER = 'email-autoconf'
DB_PASSWORD = '1234'

SELECT_USERNAME = 'SELECT `dest` FROM `mailmap` WHERE `address` = %a;'
SELECT_DISPLAY_NAME = 'SELECT `display_name` FROM `mailaccounts` WHERE `username` = %u'

DEFAULT_USERNAME = '%EMAILADDRESS%'
DEFAULT_DISPLAYNAME = '%EMAILADDRESS%'

IMAP_SERVER = {
    'PORT': 993,
    'hostname': 'imap.onlime.ch',
    'SSL': True,
    'username': '%u'
}
POP3_SERVER = {
    'PORT': 995,
    'hostname': 'pop.onlime.ch',
    'SSL': True,
    'username': '%u'
}
SMTP_SERVER = {
    'PORT': 465,
    'hostname': 'smtp.onlime.ch',
    'SSL': True,
    'username': '%u'
}

EMAIL_PROVIDER = 'onlime.ch'
