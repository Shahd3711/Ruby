require_relative 'output_handler'
require 'json'

class JsonOutput < OutputHandler
  def initialize(file_path = "activities.json")
    @file_path = file_path
  end

  def handle(event)
    File.open(@file_path, "a") do |f|
      f.puts event.to_h.to_json
    end
  end
end