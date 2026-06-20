class BankAccount
  attr_reader :balance, :owner
  def initialize(owner, initial_balance)
    @owner = owner
    @balance = initial_balance
    @rate = 0.05
  end
  def deposit(amount)
    if amount > 0
      @balance += amount
      puts "  New balance: $#{"%.2f" % @balance}"
    else
      puts "  Error: Deposit amount must be positive."
    end
  end
  def withdraw(amount)
    if amount <= @balance
    @balance -= amount
    puts "  New balance: $#{"%.2f" % @balance}"
   else
      puts "  Error: Insufficient funds. Available balance: $#{"%.2f" % @balance}"
    end
  end
  def apply_interest
    @balance += @balance * @rate
    puts "  New balance: $#{"%.2f" % @balance}"
  end
  def display_info
    puts "Owner  : #{@owner}"
    puts "Balance: $#{"%.2f" % @balance}"

  end
end
account = BankAccount.new("Alice", 1000)
puts "=== ^_^ Account Information ^_^ ==="
account.display_info
puts
puts "Depositing $500..."
account.deposit(500)
puts
puts "Withdrawing $200..."
account.withdraw(200)
puts
puts "Applying 5% interest..."
account.apply_interest
puts
puts "Attempting to overdraw $2000..."
account.withdraw(2000)
puts
account.display_info