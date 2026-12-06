local handler = {}

local phase = true
local position = vmath.vector3()

local alternate = 1

function handler.getPos()
    return position
end

function handler.setPos(pos)
    position = pos
end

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