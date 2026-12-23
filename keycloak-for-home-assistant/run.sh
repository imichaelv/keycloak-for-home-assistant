#!/usr/bin/with-contenv bashio

export KC_HTTP_ENABLED=true
export KC_HTTP_PORT=8080
export KC_HOSTNAME_STRICT=false
KC_HOSTNAME=$(bashio::config 'HOSTNAME')
KC_DB_URL_HOST=$(bashio::services "mysql" "host")
KC_DB_URL_PORT=$(bashio::services "mysql" "port")
KC_DB_USERNAME=$(bashio::services "mysql" "username")
KC_DB_PASSWORD=$(bashio::services "mysql" "password")
export KC_HOSTNAME KC_DB_URL_HOST KC_DB_URL_PORT KC_DB_USERNAME KC_DB_PASSWORD

# Keycloak only uses this when there is no admin user yet
if bashio::config.has_value 'KC_BOOTSTRAP_ADMIN_PASSWORD'; then
  KC_BOOTSTRAP_ADMIN_USERNAME=$(bashio::config 'KC_BOOTSTRAP_ADMIN_USERNAME')
  KC_BOOTSTRAP_ADMIN_PASSWORD=$(bashio::config 'KC_BOOTSTRAP_ADMIN_PASSWORD')
  export KC_BOOTSTRAP_ADMIN_USERNAME KC_BOOTSTRAP_ADMIN_PASSWORD
else
  bashio::log.info "No KC_BOOTSTRAP_ADMIN_PASSWORD set: a new installation will not get an admin user."
fi

exec /opt/keycloak/bin/kc.sh start --optimized
