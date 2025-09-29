#Find Median from Data Stream (#295)
require 'heapify'

class MedianFinder
  def initialize
    @low = []
    @high = []
  end

  def addNum(num)
    # Add to max heap (low), invert values for max-heap simulation
    Heapify.push(@low, -num)
    # Move largest from low to high
    Heapify.push(@high, -Heapify.pop(@low))
    # Balance
    Heapify.push(@low, -Heapify.pop(@high)) if @low.size < @high.size
  end

  def findMedian
    if @low.size > @high.size
      -@low[0] * 1.0
    else
      (-@low[0] + @high[0]) / 2.0
    end
  end
end
