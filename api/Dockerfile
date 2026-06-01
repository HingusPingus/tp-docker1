FROM ubuntu:latest

RUN apt-get update && \
    apt-get install -y ruby ruby-dev ruby-bundler build-essential \
                       libmysqlclient-dev libyaml-dev nodejs git \
                       mysql-client && \
    gem install bundler rails

# Generar la app Rails en modo API con MySQL
RUN rails new /app --api --database=mysql --skip-git --skip-docker --skip-ci

WORKDIR /app

# Instalar tzinfo-data para Linux
RUN sed -i 's/gem "tzinfo-data", platforms: .*/gem "tzinfo-data"/' Gemfile && bundle install

# Sobreescribir con nuestros archivos personalizados
COPY config/database.yml config/database.yml
COPY config/routes.rb config/routes.rb
COPY app/controllers/api_controller.rb app/controllers/api_controller.rb
COPY app/controllers/application_controller.rb app/controllers/application_controller.rb
COPY app/controllers/items_controller.rb app/controllers/items_controller.rb
COPY app/models/item.rb app/models/item.rb
COPY migrate/ db/migrate/

EXPOSE 3000

CMD bash -c "while ! mysqladmin ping -h mysql-db --silent 2>/dev/null; do echo 'Esperando a MySQL...'; sleep 2; done && bin/rails db:migrate && bin/rails server -b 0.0.0.0 -p 3000"