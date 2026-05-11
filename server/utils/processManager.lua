local process = {

    processId = {},
}

function process:startProcess(params)
    
    local handle = io.popen(params .. " > process.log 2>&1 & echo $!");
    -- local handle = io.popen(params .. " > /dev/null 2>&1 & echo $!");
    if not handle then return end;

    local pId = handle:read("*a"):gsub("%s+", "");
    table.insert(self.processId, pId);

    handle:close();
    return pId;
end

function process:killProcess(pId)

    os.execute("kill " .. pId);
end

function process:killAllProcess()
    for _, pId in ipairs(self.processId) do
        self:killProcess(pId);
    end
end

return process