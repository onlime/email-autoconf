import importlib
import unittest
from unittest.mock import patch

from email_autoconf.config import settings


class SettingsTests(unittest.TestCase):

    def tearDown(self):
        importlib.reload(settings)

    def test_booleans_from_environment(self):
        """Environment variables are always strings, and the string `False` must not count as true"""
        names = ('IMAP_SERVER_SSL', 'POP3_SERVER_SSL', 'SMTP_SERVER_SSL', 'SMTP_GLOBAL_PREFERRED')
        cases = {'False': False, 'false': False, '0': False, 'no': False, 'off': False, '': False, 'True': True, '1': True}
        for value, expected in cases.items():
            with self.subTest(value), patch.dict('os.environ', dict.fromkeys((*names, 'SENTRY_ENABLED'), value)):
                importlib.reload(settings)
                self.assertEqual([getattr(settings, name) for name in names], [expected] * len(names))
                self.assertIs(settings.SENTRY_CONFIG['enabled'], expected)

    def test_boolean_defaults(self):
        with patch.dict('os.environ', clear=True):
            importlib.reload(settings)
            self.assertIs(settings.IMAP_SERVER_SSL, True)
            self.assertIs(settings.POP3_SERVER_SSL, True)
            self.assertIs(settings.SMTP_SERVER_SSL, True)
            self.assertIs(settings.SMTP_GLOBAL_PREFERRED, False)
            self.assertIs(settings.SENTRY_CONFIG['enabled'], False)
