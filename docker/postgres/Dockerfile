FROM postgres:15
COPY populatedb/01-bikestore-createobjects.sql /docker-entrypoint-initdb.d/
COPY populatedb/02-bikestore-load-data.sql /docker-entrypoint-initdb.d/
