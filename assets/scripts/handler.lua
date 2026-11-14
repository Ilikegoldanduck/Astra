local handler = {}

local phase = true

function handler.getPhase()
    return phase
end

function handler.setPhase(temp)
    phase = temp
end

return handler