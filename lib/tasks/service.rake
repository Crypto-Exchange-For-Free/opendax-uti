# frozen_string_literal: true

namespace :service do
  ENV["APP_DOMAIN"] = @config["app"]["domain"]

  @switch = proc do |args, start, stop|
    case args.command
    when "start"
      start.call
    when "stop"
      stop.call
    when "restart"
      stop.call
      start.call
    else
      puts "unknown command #{args.command}"
    end
  end

  desc "Run Traefik (reverse-proxy)"
  task :proxy, [:command] do |_task, args|
    args.with_defaults(command: "start")

    @services = %w[proxy]

    def start
      puts "----- Starting the proxy -----"
      File.new("config/acme.json", File::CREAT, 0o600) unless File.exist? "config/acme.json"
      sh "docker compose up -d #{@services.join(" ")}"
    end

    def stop
      puts "----- Stopping the proxy -----"
      sh "docker compose stop -t 300 #{@services.join(" ")}"
      sh "docker compose rm -fs #{@services.join(" ")}"
    end

    @switch.call(args, method(:start), method(:stop))
  end

  desc "Run backend (vault db redis rabbitmq)"
  task :backend, [:command] do |_task, args|
    args.with_defaults(command: "start")

    @services = %w[vault db redis rabbitmq]

    def start
      puts "----- Starting dependencies -----"
      sh "docker compose up -d --wait #{@services.join(" ")}"
    end

    def stop
      puts "----- Stopping dependencies -----"
      sh "docker compose stop -t 300 #{@services.join(" ")}"
      sh "docker compose rm -fs #{@services.join(" ")}"
    end

    @switch.call(args, method(:start), method(:stop))
  end

  desc "Run influxdb"
  task :influxdb, [:command] do |_task, args|
    args.with_defaults(command: "start")

    @services = %w[influxdb]

    def start
      puts "----- Starting influxdb -----"
      sh "docker compose up -d --wait #{@services.join(" ")}"
      sh 'docker compose exec influxdb bash -c "cat peatio.sql | influx"'
    end

    def stop
      puts "----- Stopping influxdb -----"
      sh "docker compose stop -t 300 #{@services.join(" ")}"
      sh "docker compose rm -fs #{@services.join(" ")}"
    end

    @switch.call(args, method(:start), method(:stop))
  end

  desc "[Optional] Run daemons (rango, peatio daemons, barong sidekiq)"
  task :daemons, [:command] do |_task, args|
    args.with_defaults(command: "start")

    @daemons = %w[rango blockchain cron_job deposit deposit_coin_address withdraw_coin influx_writer barong_sidekiq matching order_processor trade_executor]

    def start
      puts "----- Starting daemons -----"
      sh "docker compose up -d #{@daemons.join(" ")}"
    end

    def stop
      puts "----- Stopping daemons -----"
      sh "docker compose stop -t 300 #{@daemons.join(" ")}"
      sh "docker compose rm -fs #{@daemons.join(" ")}"
    end

    @switch.call(args, method(:start), method(:stop))
  end

  desc "Run setup hooks for peatio, barong"
  task :setup, [:command] => ["vault:setup"] do |_task, args|
    if args.command != "stop"
      Rake::Task["render:config"].execute
      puts "----- Running hooks -----"
      sh 'docker compose run --rm peatio bash -c "./bin/link_config && bundle exec rake db:create db:migrate"'
      sh 'docker compose run --rm peatio bash -c "./bin/link_config && bundle exec rake db:seed"'
      sh 'docker compose run --rm barong bash -c "./bin/init_config && bundle exec rake db:create db:migrate"'
      sh 'docker compose run --rm barong bash -c "./bin/link_config && bundle exec rake db:seed"'
    end
  end

  desc "Run micro app (barong, peatio)"
  task :app, [:command] do |_task, args|
    args.with_defaults(command: "start")

    @services = %w[peatio barong gateway]

    def start
      Rake::Task["service:backend"].invoke("start")
      Rake::Task["service:setup"].invoke
      puts "----- Starting app -----"
      sh "docker compose up -d #{@services.join(" ")}"
    end

    def stop
      puts "----- Stopping app -----"
      sh "docker compose stop -t 300 #{@services.join(" ")}"
      sh "docker compose rm -fs #{@services.join(" ")}"
    end

    @switch.call(args, method(:start), method(:stop))
  end

  desc "Run the frontend application"
  task :frontend, [:command] do |_task, args|
    args.with_defaults(command: "start")

    @services = %w[frontend]

    def start
      puts "----- Starting the frontend -----"
      sh "docker compose up -d #{@services.join(" ")}"
    end

    def stop
      puts "----- Stopping the frontend -----"
      sh "docker compose stop -t 300 #{@services.join(" ")}"
      sh "docker compose rm -fs #{@services.join(" ")}"
    end

    @switch.call(args, method(:start), method(:stop))
  end

  desc "Run the tower application"
  task :tower, [:command] do |_task, args|
    args.with_defaults(command: "start")

    @services = %w[tower]

    def start
      puts "----- Starting the tower -----"
      sh "docker compose up -d #{@services.join(" ")}"
    end

    def stop
      puts "----- Stopping the tower -----"
      sh "docker compose stop -t 300 #{@services.join(" ")}"
      sh "docker compose rm -fs #{@services.join(" ")}"
    end

    @switch.call(args, method(:start), method(:stop))
  end

  desc "Run the dashboard application"
  task :dashboard, [:command] do |_task, args|
    args.with_defaults(command: "start")

    @services = %w[dashboard]

    def start
      puts "----- Starting the dashboard -----"
      sh "docker compose up -d #{@services.join(" ")}"
    end

    def stop
      puts "----- Stopping the dashboard -----"
      sh "docker compose stop -t 300 #{@services.join(" ")}"
      sh "docker compose rm -fs #{@services.join(" ")}"
    end

    @switch.call(args, method(:start), method(:stop))
  end

  desc "[Optional] Run utils (mailer)"
  task :utils, [:command] do |_task, args|
    args.with_defaults(command: "start")

    @services = %w[mailer]

    def start
      puts "----- Starting utils -----"
      sh "docker compose up -d #{@services.join(" ")}"
    end

    def stop
      puts "----- Stopping Utils -----"
      sh "docker compose stop -t 300 #{@services.join(" ")}"
      sh "docker compose rm -fs #{@services.join(" ")}"
    end

    @switch.call(args, method(:start), method(:stop))
  end

  desc "Set up and start all services with dependencies (does not run optional ones)"
  task :all, [:command] => ["render:config"] do |_task, args|
    args.with_defaults(command: "start")

    def start
      Rake::Task["service:proxy"].invoke("start")
      Rake::Task["service:backend"].invoke("start")
      Rake::Task["service:influxdb"].invoke("start")
      Rake::Task["service:setup"].invoke("start")
      Rake::Task["service:app"].invoke("start")
      Rake::Task["service:frontend"].invoke("start")
      Rake::Task["service:tower"].invoke("start")
      Rake::Task["service:dashboard"].invoke("start") unless @config["images"]["dashboard"] == "changeme"
      Rake::Task["service:utils"].invoke("start")
      Rake::Task["service:daemons"].invoke("start")
    end

    def stop
      Rake::Task["service:frontend"].invoke("stop")
      Rake::Task["service:tower"].invoke("stop")
      Rake::Task["service:dashboard"].invoke("stop") unless @config["images"]["dashboard"] == "changeme"
      Rake::Task["service:proxy"].invoke("stop")
      Rake::Task["service:app"].invoke("stop")
      Rake::Task["service:daemons"].invoke("stop")
      Rake::Task["service:utils"].invoke("stop")
      Rake::Task["service:setup"].invoke("stop")
      Rake::Task["service:influxdb"].invoke("stop")
      Rake::Task["service:backend"].invoke("stop")
    end

    @switch.call(args, method(:start), method(:stop))
  end
end
