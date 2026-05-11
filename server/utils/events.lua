local events = {}

events.Listeners = events.Listeners or {};

function events:Connect(eventName, func)
    
    if not self.Listeners[eventName] then
        self.Listeners[eventName] = {};
    end
    
    table.insert(self.Listeners[eventName], func);
end

function events:Fire(eventName, data)

    local listeners = self.Listeners[eventName];
    if not listeners then return end;

    for _, func in ipairs(listeners) do
        func(data);
    end
end


function events:FireClient(client, data)

    self:Fire("FireClient", {
        Client = client,
        Data = data
    });
end

function events:FireAllClients(data)
    self:Fire("FireAllClients", data);
end

return events