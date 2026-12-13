local cdk = require "pck.cdk"
kpse.set_program_name "luatex"
local lapp = require "lapp-mk4"

local commands = {
  init = {
    msg = [[
Initialize a new book
<url> (string) Book URL in the Czech digital library
  ]], command = function(args)
      print("Initializing package...")
      print("Book URL: " .. args.url)
      local book_data = cdk.get_ris(args.url)
      print(book_data)
      -- Add your initialization code here
    end,
  },
  add= {
    msg = [[
Add a new page to the book
<url> (string)  Page URL in the Czech digital library
]], command = function(args)
  print("hello add")
  print("Adding page...", args.url)
end
  }
}

local main_help = [[
pck - A command line tool for working with the Prameny České kuchyně digital library

Avalailable commands:
]]

local command_list = {}
for cmd, info in pairs(commands) do
  table.insert(command_list, cmd)
end
table.sort(command_list)
main_help = main_help .. table.concat(command_list, "\n")

local command = commands[arg[1] or ""]

if command == nil then
  print("Unknown command: " .. (arg[1] or ""))
  print(main_help)
  os.exit(0)
end

table.remove(arg, 1) -- Remove the command from the arguments
local args = lapp(command.msg)
local result = command.command(args)





