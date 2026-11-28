local npcs = {}

local npcTable = {
    [hash("/dream1")] = {"Me", "Where am I?", "This.. seems familiar..?"},
    [hash("/sign")] = {"Sign", "Hi! You should press \'Z\' to move to the next text.", "idk, uhh have fun :p"},
    [hash("/sign1")] = {"Sign", "Did you know, \"Z\" can be used to interact with objects?", "Try it out on those levers behind you!"},
    [hash("/sign2")] = {"Sign", "Put these boxes on these plates!", "They'll open up something."},
    [hash("/sign3")] = {"Sign", "Press \"Space\" to open a new perspective!"},
    [hash("/sign4")] = {"Sign", "Hi! Sorry sorry didn't finish the level yet..", "You should use astral on the boxes.", "I'll... show up later in the puzzle! See ya!"},
    [hash("/sign5")] = {"Sign", "Hi! Once again!", "Remember what we did in the last puzzle?", "I hope you did! This one's the same concept somewhat :p", "Just remember to do the other room :p"},
    [hash("/sign6")] = {"Sign", "Just a rant but why my konjac snack stinky :("},
    [hash("/start1")] = {"Alarm", "*Ring Ring Ring*"},
    [hash("/bed")] = {"Bed", "I sleep there."},
    [hash("/stool")] = {"Stool", "Uncomfortable"},
    [hash("/wardrobe")] = {"Wardrobe", "I only own purple"}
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