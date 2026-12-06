FROM ruby:3.3.14
RUN apt-get update -qq && apt-get install -y build-essential libpq-dev node.js

RUN mkdir /ruby_app
WORKDIR /ruby_app

COPY .ruby-version Gemfile /ruby_app/
COPY Gemfile.lock /ruby_app/Gemfile.lock

RUN bundle install
COPY . /ruby_app