require_relative '../stock_picker'

describe '#stock_picker' do
  it 'returns the correct days for the basic example' do
    expect(stock_picker([17, 3, 6, 9, 15, 8, 6, 1, 10])).to eq([1, 4])
  end

  it 'handles the lowest day being the last day' do
    # You can't buy on the last day because you can't sell afterwards.
    # The best pair here is buying at 3 (index 0) and selling at 10 (index 3).
    expect(stock_picker([3, 8, 5, 10, 1])).to eq([0, 3])
  end

  it 'handles the highest day being the first day' do
    # You can't sell on the first day. 
    # Best pair: buy at 2 (index 1) and sell at 15 (index 3).
    expect(stock_picker([20, 2, 5, 15, 3])).to eq([1, 3])
  end

  it 'works with a simple two-day increase' do
    expect(stock_picker([1, 10])).to eq([0, 1])
  end

  it 'picks the best profit when multiple profit opportunities exist' do
    # Potential profits: 1 to 10 (9), or 2 to 20 (18). Should pick 18.
    expect(stock_picker([1, 10, 2, 20])).to eq([0, 3])
  end

  it 'returns the pair with the smallest loss if no profit is possible' do
    # This is a "stretch" edge case. Usually, Odin expects the best 
    # possible outcome even if it's a downward trend.
    expect(stock_picker([10, 8, 5, 2])).to eq([0, 1])
  end
end