local mainPath = arg[0];

local handle = io.popen("realpath '" .. mainPath .. "'");
if not handle then return end;

local absoluteMain = handle:read("*a"):gsub("\n", "");
handle:close();

local scriptDir = absoluteMain:match("(.*/)");

scriptDir = scriptDir:gsub("/$", "");

-- package.path = package.path .. ";" .. scriptDir .. "/?.lua";
-- package.cpath =
--     package.cpath .. ";" .. scriptDir .. "/../bin/deps/lib/lua/5.1/?.so"
local root = scriptDir .. "/../bin/deps";

package.path =
    scriptDir .. "/?.lua;" ..
    scriptDir .. "/?/init.lua;" ..

    root .. "/share/lua/5.1/?.lua;" ..
    root .. "/share/lua/5.1/?/init.lua;" ..

    package.path;

package.cpath =
    root .. "/lib/lua/5.1/?.so;" ..
    package.cpath;

local events = require("utils.events");
local serverM = require("utils.serverM");
local inputM = require("inputManager");
local processM = require("utils.processManager");
local eventActions = require("eventActions");

-- loading js and python 
local pyPath = scriptDir .. "/../engine/controller.py";
local pythonPath = scriptDir .. "/../.venv/bin/python3";

processM:startProcess("cd '" .. scriptDir .. "/..' && npm start", "javaScript.log");
processM:startProcess(pythonPath .. " " .. pyPath, "python.log");

events:Connect("ClientsConnected", function()
    
    events:FireAllClients({
        EventName = "init",
        Data = {
            Keys = inputM.Keys,
        }
        
    });
end)

local socket = require("socket");

socket.sleep(0.5);
serverM:start();

