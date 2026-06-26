# jisu-solr

A project to centralize solr configs and python ingestion environment for the Jews in the Soviet Union Project.

This repository handles two things:

- solr: config files and docker-compose as standalone solr
- ingestion scripts: in python, with EPUBS

## Solr

### Requirements

- docker desktop

### Setup

- handover ownership of the `jisu` directory:
  - `sudo chown -R 8983:8983 ./jisu`
  - this allows solr to write into this directory
- add your old user back to the list of admins of those files
  - `sudo chown -R 777 ./jisu`
  - this allows us to modify those files again.
- `docker compose up`

## Python ingestion scripts

### Requirements

- `pyenv` to manage python versions
- `venv` to manage project python package isolation

### Setup

- `pyenv install` - install correct python version
- `python -m venv .venv` - create a new isolated env named `.venv`
- `source .venv/bin/activate` - activate environment, 
- `pip install -r requirements.txt` - install python packages
- TODO: add devcontainer instructions, change requirements
- `deactivate` when you are done.
- request access to the NYU Box directory with the JISU books
- copy the epubs into a directory at the root of this project called `docs`

### Ingest books

- `python ingest_epub_books.py` 

## Deployment Script

Test and experiment with schemas here with local dockerized solr installations. When ready copy the config files into the `discovery-solr-core-confs` via the `publish-solr-configs.sh` script. Then create a PR for that repository. Devops team should be contacted in order to restart the solr instance and have those changes reflect.

## Adding additional ebooks

For production, the python ingest_epub scripts will ingest all the EPUBs contained in the 'docs' directory here.  Note that 're-ingesting' existing EPUB files will not harm the data in Solr so the contents of the 'docs' directory should include all the EPUBs that will be available in jisu-reader.

TODO: move this instruction into the go documentation
The 'docs' directory here is also setup as a Docker Pages directory used by the [jisu-pub-server](https://github.com/nyudlts/jisu-pub-server) project.  See that project's ReadMe about adding new EPUB's for production.
