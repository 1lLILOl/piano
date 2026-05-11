local events = require("utils.events");

local input = {

    -- Keys = {
    --     ["q"] = 1,  ["w"] = 2,  ["e"] = 3,  ["r"] = 4,  ["t"] = 5,
    --     ["y"] = 6,  ["u"] = 7,  ["i"] = 8,  ["o"] = 9,  ["p"] = 10,

    --     ["1"] = 11, ["2"] = 12, ["3"] = 13, ["4"] = 14, ["5"] = 15,
    --     ["6"] = 16, ["7"] = 17, ["8"] = 18, ["9"] = 19, ["0"] = 20
    -- }

    -- Keys = {
    --     ["q"] = 0, ["w"] = 2, ["e"] = 4, ["r"] = 5, ["t"] = 7,
    --     ["y"] = 9, ["u"] = 11, ["i"] = 12, ["o"] = 14, ["p"] = 16,

    --     ["1"] = 1, ["2"] = 3, ["3"] = 6, ["4"] = 8, ["5"] = 10,
    --     ["6"] = 13, ["7"] = 15, ["8"] = 17, ["9"] = 18, ["0"] = 20,
    -- }
    Keys = {
        ["q"] = 0,   -- C
        ["2"] = 1,   -- C#

        ["w"] = 2,   -- D
        ["3"] = 3,   -- D#

        ["e"] = 4,   -- E

        ["r"] = 5,   -- F
        ["5"] = 6,   -- F#

        ["t"] = 7,   -- G
        ["6"] = 8,   -- G#

        ["y"] = 9,   -- A
        ["7"] = 10,  -- A#

        ["u"] = 11   -- B
    }
}

events:Connect("keyPressed", function(data)
    
    local key = data.Key;
    if not key then return end;

    local value = input.Keys[key];
    if not value then return end;
    
    local subEvn = data.subEvn;

    events:FireAllClients({
        EventName = subEvn,
        Data = {
            Value = value,
        }

    });


end)

return input