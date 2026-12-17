# Set up trackers (set to nil)
# Loop through every day as a possible buy day
# Inside that loop, go through only the days after it as possible sell days
# Work out the profit for this pair
# Check whether it beats the best profit
# After both loops finish, return the pair


def stock_picker(prices)
    #set best best profit to 0
    best_profit = 0
    #initialize buy and sell
    best_buy_day = nil
    best_sell_day = nil

    #loop through day array
    prices.each_with_index do | buy_price, buy_day |
        #ensure sell days are after buy days
        (buy_day + 1).upto(prices.length - 1) do |sell_day|

            #current profit
            current_profit = prices[sell_day] - buy_price

            if current_profit > best_profit
            #set current profit to best profit
            best_profit = current_profit
            #save best buy day
            best_buy_day = buy_day

            #save best sell day
            best_sell_day = sell_day
            end
        end
    end
        #return pair of days
        return [best_buy_day, best_sell_day]
end

p stock_picker([1, 5, 3])  # should print [1, 4]