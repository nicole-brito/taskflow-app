# Dockerfile
FROM ruby:3.2

# instalar dependências do sistema + node/npm para suportar npx
RUN apt-get update -qq && apt-get install -y build-essential libpq-dev nodejs npm

WORKDIR /taskflow

COPY Gemfile* ./
RUN bundle install
RUN npm install --global yarn

COPY . .

# comando padrão (se quiser manter o mesmo do docker-compose, ajuste)
CMD ["bash", "-c", "rm -f tmp/pids/server.pid && bundle exec rails s -p 3000 -b '0.0.0.0'"]
