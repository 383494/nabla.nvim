-- Load oplus from OPLUS_DIR (a checkout of https://github.com/383494/oplus-lua),
-- or from the runtimepath when it is installed (e.g. via luarocks).
local oplus_dir = os.getenv("OPLUS_DIR")
if oplus_dir then
  package.path = oplus_dir .. '/lua/?.lua;' .. package.path
  package.loaded['oplus'] = dofile(oplus_dir .. '/lua/oplus.lua')
end
