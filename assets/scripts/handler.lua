local handler = {}

local phase = true
local position = vmath.vector3()
local direction = {false, false, false, false}

local alternate = 1

function handler.getDirection()
    return direction
end

function handler.setDirection(num, toggle)
    direction[num] = toggle
end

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

--Mine sweeper 
local minesweeperInGame = false

function handler.minessweeperGetStatus()
    return minesweeperInGame
end

function handler.minessweeperChangeStatus(status)
    minesweeperInGame = status
end

return handler