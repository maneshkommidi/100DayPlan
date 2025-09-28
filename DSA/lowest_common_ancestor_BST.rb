#235. Lowest Common Ancestor of a Binary Search Tree
def lowest_common_ancestor(root, p, q)
  return nil if root.nil?

  if p.val < root.val && q.val < root.val
    lowest_common_ancestor(root.left, p, q)
  elsif p.val > root.val && q.val > root.val
    lowest_common_ancestor(root.right, p, q)
  else
    root
  end
end
