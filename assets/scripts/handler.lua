local handler = {}

local phase = true

local alternate = 1

function handler.getPhase()
    return phase
end

function handler.setPhase(temp)
    phase = temp
end

function handler.alternate()
    alternate = alternate * -1
    return alternate
end

return handler