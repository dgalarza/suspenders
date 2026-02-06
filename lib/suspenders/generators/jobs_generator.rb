require_relative "base"

module Suspenders
  class JobsGenerator < Generators::Base
    def add_jobs_gem
      gem "solid_queue"
      Bundler.with_clean_env { run "bundle install" }
    end

    def configure_background_jobs_for_rspec
      generate "solid_queue:install"
    end

    def initialize_active_job
      copy_file(
        "active_job.rb",
        "config/initializers/active_job.rb",
      )
    end

    def configure_active_job
      configure_application_file(
        "config.active_job.queue_adapter = :solid_queue",
      )
      configure_environment "test", "config.active_job.queue_adapter = :inline"
    end

    private

    def configure_application_file(config)
      inject_into_file(
        "config/application.rb",
        "\n    #{config}",
        before: "\n  end",
      )
    end
  end
end
