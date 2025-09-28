#Validate Binary Search Tree (#98)
def is_valid_bst(root)
  validate(root, nil, nil) 
end

def validate(node, lower, upper)
  return true if node.nil?
  val = node.val
  return false if (lower && val <= lower) || (upper && val >= upper)

  validate(node.left, lower, val) && validate(node.right, val, upper)
end
