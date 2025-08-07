# frozen_string_literal: true

require "yaml"
require "base64"
require "erb"

CONFIG_PATH = "config/app.yml"
UTILS_PATH = "config/utils.yml"

@config = YAML.load_file(CONFIG_PATH)
@utils = YAML.load_file(UTILS_PATH)

# Add your own tasks in files placed in lib/tasks ending in .rake
Dir.glob("lib/tasks/*.rake").each do |task|
  load task
end
