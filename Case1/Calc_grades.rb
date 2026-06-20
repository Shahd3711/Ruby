print "How many scores? "
total = gets.chomp.to_i
scores = []
total.times do |index|
  print "Enter score #{index + 1}: "
  score = gets.chomp.to_f 
  
  scores.push(score)
end
average = scores.sum / scores.size
highest = scores.max
lowest = scores.min
if average >= 90
  letter_grade = "A"
elsif average >= 80
  letter_grade = "B"
elsif average >= 70
  letter_grade = "C"
elsif average >= 60
  letter_grade = "D"
else
  letter_grade = "F"
end
puts "\nResults:"
puts "  Average : #{average.round(2)}" 
puts "  Grade   : #{letter_grade}"
puts "  Highest : #{highest.to_i}" 
puts "  Lowest  : #{lowest.to_i}"