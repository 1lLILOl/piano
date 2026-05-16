local events = require("utils.events");

local input = {

    Keys = {
    -- Primeira oitava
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

    ["u"] = 11,  -- B


    -- Segunda oitava
    ["z"] = 12,  -- C
    ["s"] = 13,  -- C#

    ["x"] = 14,  -- D
    ["d"] = 15,  -- D#

    ["c"] = 16,  -- E

    ["v"] = 17,  -- F
    ["g"] = 18,  -- F#

    ["b"] = 19,  -- G
    ["h"] = 20,  -- G#

    ["n"] = 21,  -- A
    ["j"] = 22,  -- A#

    ["m"] = 23   -- B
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