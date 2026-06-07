FROM docker.io/php:8.5-cli-alpine

ENV XDEBUG_MODE=debug,develop \
	XDEBUG_START_WITH_REQUEST=trigger \
	XDEBUG_START_UPON_ERROR=no \
	XDEBUG_CLIENT_HOST=127.0.0.1 \
	XDEBUG_CLIENT_PORT=9003

COPY --from=docker.io/composer/composer:2-bin /composer /usr/bin/composer
COPY --from=docker.io/mlocati/php-extension-installer /usr/bin/install-php-extensions /usr/local/bin/

RUN install-php-extensions intl xdebug zip

COPY xdebug-recommended.ini /usr/local/etc/php/conf.d/
