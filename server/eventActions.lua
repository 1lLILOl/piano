local events = require("utils.events");
local processM = require("utils.processManager");

local eventActions = {

    AppClosed = function()
        processM:killAllProcess();

        os.exit();
    end

}


events:Connect("AppClosed", eventActions.AppClosed);


return eventActions