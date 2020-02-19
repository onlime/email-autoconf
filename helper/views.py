from flask import render_template

class Views(object):

    def __init__(self, config: object):
        self.config = config

    def render_view(self, view: str, username: str, display_name: str, domain: str):
        return render_template(
            view,
            email_provider = self.config["EMAIL_PROVIDER"],
            domain = domain,
            display_name = display_name,
            username = username,
            imap_server = self.config["IMAP_SERVER_HOSTNAME"],
            imap_port = self.config["IMAP_SERVER_PORT"],
            imap_ssl = self.config["IMAP_SERVER_SSL"],
            pop3_server = self.config["POP3_SERVER_HOSTNAME"],
            pop3_port = self.config["POP3_SERVER_PORT"],
            POP3_ssl = self.config["POP3_SERVER_SSL"],
            smtp_server = self.config["SMTP_SERVER_HOSTNAME"],
            smtp_port = self.config["SMTP_SERVER_PORT"],
            smtp_ssl = self.config["SMTP_SERVER_SSL"]
        )