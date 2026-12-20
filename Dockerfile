FROM ruby:3.4.13

# System libraries required for pg, nokogiri, and Node assets
RUN apt-get update && apt-get install -y --no-install-recommends \
      build-essential \
      libpq-dev \
      libxml2-dev \
      libxslt1-dev \
      nodejs \
      libssl-dev \
    && rm -rf /var/lib/apt/lists/*

# Install Rails and gems (based on Gemfile)
RUN gem install rails -v 8.1.4.1 --no-document \
 && gem install pg -v '~> 1.7' --no-document \
 && gem install puma -v '~> 7.2' --no-document \
 && gem install devise --no-document \
 && gem install nokogiri -v '~> 1.19.7' --no-document

WORKDIR /app

# Copy Gemfile and Gemfile.lock first for layer caching
COPY Gemfile Gemfile.lock ./

# Install gems
RUN bundle install --jobs 4 --retry 5

# Copy the rest of the application
COPY . .

# Expose the Rails server port
EXPOSE 3000

# Start the Rails server using puma directly (avoids "rails new" wrapper)
# Puma loads config.ru automatically from the working directory
CMD ["bundle", "exec", "puma", "-b", "tcp://0.0.0.0:3000"]