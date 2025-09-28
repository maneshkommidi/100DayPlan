#Binary Tree Preorder Traversal (#144)
def preorder_traversal(root)
  return [] if root.nil?
  [root.val] + preorder_traversal(root.left) + preorder_traversal(root.right)
end
