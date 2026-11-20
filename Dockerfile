# rails new 用 兼 開発用の Dockerfile
# (src/Dockerfile は rails new が生成する本番用)

FROM ruby:4

ENV HISTFILE=/usr/src/.bash_history

# Install base packages
RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y curl postgresql-client libpq-dev libjemalloc2 libvips vim && \
    rm -rf /var/lib/apt/lists /var/cache/apt/archives

RUN gem install bundler
# rails 8系の最新
RUN gem install rails -v '~> 8.0'

EXPOSE 3000
# rails s でbindするIPのデフォルトを0.0.0.0に
ENV BINDING=0.0.0.0
