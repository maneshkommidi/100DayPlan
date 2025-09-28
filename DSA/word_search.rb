#Word Search (#79)
def exist(board, word)
  rows.cols = board.size, board[0].size

  dfs = lambda do |r, c, idx|
    return true if idx == word.length
    return false if r < 0 || c < 0 || r >= rows || c >= cols
    return false if board[r][c] != word[idx]

    tmp = board[r][c]
    board[r][c] = "#"
    found = dfs.call(r+1, c, idx + 1) ||
            dfs.call(r-1, c, idx + 1) ||
            dfs.call(r, c+1, idx + 1) ||
            dfs.call(r, c-1, idx + 1)
    board[r][c] = tmp
    found
  end

  rows.each do |r|
    cols.each do |c|
      return true if dfs.call(r, c, 0)
    end
  end
  false
end
