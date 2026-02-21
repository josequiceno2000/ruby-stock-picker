def stock_picker(stocks) 
  # Create variables
  max_profit = -Float::INFINITY
  best_days = Array.new(2)
  

  # Iterate through stocks
  puts "\n--- Iterating through stocks with index ---"
  stocks.each_with_index do |value, index|
    i = index
    first_day_value = value
    next if i == stocks.length - 1
    stocks.each_with_index do |value, jndex|
      j = jndex
      second_day_value = value
      profit = second_day_value - first_day_value
      next if j <= i
      
      if (profit > max_profit)
        puts "\nIndex #{i} has stock at price #{value}"
        puts "Index #{j} has stock at price #{value}" 
        puts "\nToday's profit $#{profit} is greater than the current max $#{max_profit}"
        best_days = [i, j]
        max_profit = profit
        puts "\nNew max profit: #{max_profit}"
        puts "New best days #{best_days}"
      end
    end
  end

  puts "\nFinal max profit: #{max_profit}"
  puts "Final best days #{best_days}"
  best_days
end