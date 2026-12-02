
FROM ruby:3.2-alpine

WORKDIR /app

RUN apk add --no-cache build-base

COPY Gemfile Gemfile.lock ./
RUN bundle install

COPY . .

ENV RACK_ENV=production
ENV PORT=8080

EXPOSE 8080

CMD ["sh", "-c", "bundle exec puma -p ${PORT:-8080} -b 0.0.0.0 config.ru"]

