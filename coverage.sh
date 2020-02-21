#!/bin/bash

coverage run tests.py
coverage xml -i

sed -i -e 's/\/app/\/root\/src/' /app/coverage.xml
