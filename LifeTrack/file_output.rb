require_relative 'output_handler'

class FileOutput < OutputHandler
  def initialize(log_path = "activity.log")
    @log_path = log_path
  end

  def handle(event)
    File.open(@log_path, "a") do |f|
      f.puts event.to_s
    end
  end
end