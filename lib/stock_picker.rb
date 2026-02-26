# lib/stock_picker.rb
# Like a 5-year-old:
# - Prices are candies each day
# - You buy once, later you sell once
# - We want the biggest "sell - buy"

def stock_picker(prices)
  best_buy = 0
  best_sell = 0
  best_profit = -Float::INFINITY

  prices.each_with_index do |buy_price, buy_day|
    prices.each_with_index do |sell_price, sell_day|
      next if sell_day <= buy_day

      profit = sell_price - buy_price
      if profit > best_profit
        best_profit = profit
        best_buy = buy_day
        best_sell = sell_day
      end
    end
  end

  [best_buy, best_sell]
end