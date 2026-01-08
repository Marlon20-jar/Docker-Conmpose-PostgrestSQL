-- Roles
CREATE ROLE authenticator LOGIN PASSWORD 'auth_dev' NOINHERIT;
CREATE ROLE web_anon NOLOGIN;

-- Esquema API
CREATE SCHEMA api;

-- Permisos sobre el esquema
GRANT USAGE ON SCHEMA api TO web_anon;

-- Concede a authenticator la membresía de web_anon
GRANT web_anon TO authenticator;

-- Permisos por defecto en tablas dentro del esquema
ALTER DEFAULT PRIVILEGES IN SCHEMA api
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO web_anon;