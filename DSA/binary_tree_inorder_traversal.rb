#Binary Tree Inorder Traversal (#94)
def inorder_traversal(root)
  return [] if root.nil?
  inorder_traversal(root.left) + [root.val] + inorder_traversal(root.right)
end
