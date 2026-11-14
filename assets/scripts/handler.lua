local handler = {}

local phase = true

function handler.getThing()
    return phase
end

function handler.setThing(temp)
    phase = temp
end

return handler