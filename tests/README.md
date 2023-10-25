## Running tests localy

You can run all the tests on you local development machine with this steps:

1. Clone the repository git clone https://gitlab.com/onlime/email-autoconf.git` 
2. Create the venv with `python3 -m venv venv`
3. Activate the venv with `. venv/bin/activate`
4. Install required Python modules: `pip install -r requirements.txt`
5. Run the DB docker container `docker-compose up -d db` (currently not needed)
6. Import the testing SQL `cat docker/email-autoconf.sql | mysql -u root -h 127.0.0.1 -P 33060 email-autoconf` (currently not needed)
7. Run the tests `python3 tests.py`
