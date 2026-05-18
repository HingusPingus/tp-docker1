FROM ubuntu:latest

RUN apt-get update && \
    apt-get install -y ruby ruby-dev ruby-bundler build-essential \
                       postgresql postgresql-contrib libpq-dev \
                       libyaml-dev nodejs git && \
    gem install bundler rails

# Generar la app Rails en modo API con PostgreSQL
RUN rails new /app --api --database=postgresql --skip-git --skip-docker --skip-ci

WORKDIR /app

# Sobreescribir con nuestros archivos personalizados
COPY config/database.yml config/database.yml
COPY config/routes.rb config/routes.rb
COPY app/controllers/api_controller.rb app/controllers/api_controller.rb
COPY app/controllers/application_controller.rb app/controllers/application_controller.rb
COPY app/controllers/items_controller.rb app/controllers/items_controller.rb
COPY app/models/item.rb app/models/item.rb
COPY db/migrate/ db/migrate/

# Inicializar PostgreSQL, crear usuario/base de datos y correr migraciones
RUN service postgresql start && \
    until pg_isready -q; do sleep 1; done && \
    su - postgres -c "psql -c \"CREATE USER app_user WITH PASSWORD 'app_password';\"" && \
    su - postgres -c "psql -c \"CREATE DATABASE app_development OWNER app_user;\"" && \
    su - postgres -c "psql -c \"GRANT ALL PRIVILEGES ON DATABASE app_development TO app_user;\"" && \
    bin/rails db:migrate

EXPOSE 3000

CMD service postgresql start && bin/rails server -b 0.0.0.0 -p 3000