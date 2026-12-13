local cite_template = "https://citace.ceskadigitalniknihovna.cz/api/v1?url=$url&format=html&lang=cs&exp=$format"
local https = require("ssl.https")
local ltn12 = require("ltn12")

local function make_citeurl(url, format)
  local uuid = url:match("(uuid:[a-f0-9%-]+)")
  if not uuid then
    print("Error: Invalid URL, UUID not found")
    print("Used URL: " .. url)
    os.exit(1)
  end
  local api_url = "https://api.ceskadigitalniknihovna.cz&uuid=" .. uuid
  return cite_template:gsub("%$url", api_url):gsub("%$format", format)
end

local function download_https(url)
    local response_body = {}

    local res, code, headers, status = https.request{
        url = url,
        sink = ltn12.sink.table(response_body)
    }

    if not res then
        return nil, code, headers, status
    end

    return table.concat(response_body), code, headers, status
end

local M = {}

function M.get_ris(url)
  local cite_url = make_citeurl(url, "ris")
  local result, code, headers, status = download_https(cite_url)
  return result, code, headers, status
end

return M
