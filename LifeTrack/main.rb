require_relative 'activity_record'
require_relative 'broadcaster'
require_relative 'console_output'
require_relative 'file_output'
require_relative 'json_output'

broadcaster = Broadcaster.new
broadcaster.register(ConsoleOutput.new)
broadcaster.register(FileOutput.new("activity.log"))
broadcaster.register(JsonOutput.new("activities.json"))

CATEGORIES = {
  "1" => "WORK",
  "2" => "STUDY",
  "3" => "EXERCISE",
  "4" => "SOCIAL"
}

def prompt(message)
  print message
  input = gets.chomp
  input.empty? ? prompt(message) : input
end

loop do
  puts "\n=== Activity Tracker ==="
  puts "1. Log work"
  puts "2. Log study"
  puts "3. Log exercise"
  puts "4. Log social"
  puts "5. Exit"
  print "\nChoose: "

  choice = gets.chomp

  break if choice == "5"

  unless CATEGORIES.key?(choice)
    puts "Invalid option. Please choose 1-5."
    next
  end

  category = CATEGORIES[choice]
  description = prompt("Description: ")

  duration = loop do
    input = prompt("Duration (minutes): ")
    num = input.to_i
    break num if num > 0
    puts "Duration must be a positive number."
  end

  event = ActivityRecord.new(category, description, duration)
  broadcaster.broadcast(event)
end

puts "\nGoodbye! Activities saved."