local events = require("utils.events");
local uv = require("luv");
local cjson = require("cjson");

local function tableLength(t)
    local count = 0;

    for _ in pairs(t) do
        count = count + 1;
    end

    return count;
end

local M = {}

M.clients = M.clients or {};

events:Connect("FireClient", function(data)

    local client = data.Client;
    data = data.Data;

    client = M.clients[client];
    if not client then return end;
    
    client:write(cjson.encode(data) .. "\n");
end)

events:Connect("FireAllClients", function(data)
    
    for _, client in pairs(M.clients) do
        
        client:write(cjson.encode(data) .. "\n");
    end
end)

    
print("Server initied");

M.server = uv.new_tcp();
M.server:bind("127.0.0.1", 5000);

M.server:listen(128, function(err)

    local client = uv.new_tcp();

    M.server:accept(client);

    M.clients[client] = client;
    if tableLength(M.clients) > 1 then
        events:Fire("ClientsConnected"); 
    end
    

    client:read_start(function(err, data)
        
        if not data then
            client:close();
            M.clients[client] = nil;
            return;
        end;
        local msg = cjson.decode(data);
        if not msg.EventName then return end;
        
        events:Fire(msg.EventName, msg.Data);
            
    end)
end)

function M:start()
    uv.run("default");
end

return M




