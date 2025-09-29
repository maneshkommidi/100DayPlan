#215. Kth Largest Element in an Array

def find_kth_largest(nums, k)
  nums.sort_by { |num| -num }[k-1]
end