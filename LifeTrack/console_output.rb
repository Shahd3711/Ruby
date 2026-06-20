require_relative 'output_handler'

class ConsoleOutput < OutputHandler
  def handle(event)
    puts "\n#{event}"
    puts "Event recorded."
  end
end