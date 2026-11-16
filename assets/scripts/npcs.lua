local npcs = {}

local npcTable = {
    [hash("/baller")] = {"baller", "abba", "baab", "cabba"},
    [hash("/sign")] = {"Sign", "Hi! You should press \'Z\' to move to the next text.", "idk, uhh have fun :p"},
    [hash("/sign1")] = {"Sign", "Did you know, \"Z\" can be used to interact with objects?", "Try it out on those levers behind you!"},
    [hash("/sign2")] = {"Sign", "Put these boxes on these plates!", "They'll open up something."},
    [hash("/sign3")] = {"Sign", "Press \"Space\" to open a new perspective!"},
    [hash("/sign4")] = ("Sign", "Hi! Sorry sorry didn't finish the level yet..", "You should use astral on the boxes.", "I'll... show up later in the puzzle! See ya!")
}

function npcs.offNpc(toggle)
    local temp = offNpc
    offNpc = toggle
    return temp
end

function npcs.getNpcs(npc) 
    return npcTable[npc]
end

return npcs