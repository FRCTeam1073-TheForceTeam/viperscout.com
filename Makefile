# Publish the site to /var/www/viperscout.com. Apache serves it from there, not from this checkout.
#   make deploy   copy it to /var/www/viperscout.com on this machine
#   make release  push it to every live server over ssh (push-dir)
# deploy-dir and push-dir are installed in /usr/bin by the ansible-runner role.
# Files that only exist on the servers are listed in www/.deployignore so --delete leaves them alone.

.DEFAULT_GOAL := help

.PHONY: help
help:
	@echo "make deploy    copy www to /var/www/viperscout.com here"
	@echo "make release   push it to every live server"

.PHONY: deploy
deploy:
	deploy-dir www viperscout.com

.PHONY: release
release:
	PUSH_ROOT=/var/www push-dir www viperscout.com
