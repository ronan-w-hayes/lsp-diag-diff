local M = {}
function M.diff_counts(gz_path)
  local p = assert(io.popen("gzip -dc " .. gz_path, "r"))
  local warns, errs = 0, 0
  for line in p:lines() do
    if line:find("WARN") then warns = warns + 1 end
    if line:find("ERROR") then errs = errs + 1 end
  end
  p:close()
  pcall(io.write, string.format("--- prev\n+++ curr\n-warn=%d\n+err=%d\n", warns, errs))
end
return M