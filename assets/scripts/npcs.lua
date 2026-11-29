local npcs = {}

--Effects ig: 1. change name, 2. Shakey Shakey
local npcTable = {
    [hash("/dream1")] = {"Me", "Where am I?", "This.. seems familiar..?"},
    [hash("/sign")] = {"Sign", "Hi! You should press \'Z\' to move to the next text.", "idk, uhh have fun :p"},
    [hash("/sign1")] = {"Sign", "Did you know, \"Z\" can be used to interact with objects?", "Try it out on those levers behind you!"},
    [hash("/sign2")] = {"Sign", "Put these boxes on these plates!", "They'll open up something."},
    [hash("/sign3")] = {"Sign", "Press \"Space\" to open a new perspective!"},
    [hash("/sign4")] = {"Sign", "Hi! Sorry sorry didn't finish the level yet..", "You should use astral on the boxes.", "I'll... show up later in the puzzle! See ya!"},
    [hash("/sign5")] = {"Sign", "Hi! Once again!", "Remember what we did in the last puzzle?", "I hope you did! This one's the same concept somewhat :p", "Just remember to do the other room :p"},
    [hash("/sign6")] = {"Sign", "Just a rant but why my konjac snack stinky :("},
    [hash("/start1")] = {"Alarm", {2, 5}, "*Ring Ring Ring*", {1, "Me"}, "Oh shoot it's already 7:30, I have to go to school."},
    [hash("/bed")] = {"Bed", "I sleep there."},
    [hash("/stool")] = {"Stool", "Uncomfortable"},
    [hash("/wardrobe")] = {"Wardrobe", "I only own purple"},
    [hash("/door1")] = {"Door", "My home", {3, {"start1", 2}}},
    [hash("/door2")] = {"Door", "My neighbors home"},
    [hash("/door3")] = {"Door", "IT's a door"},
    [hash("/door4")] = {"Door", "I think someone's home"},
    [hash("/door5")] = {"Door", "Why am I checking these doors?"},
    [hash("/door6")] = {"Door", "Another door"},
    [hash("/door7")] = {"Door", "I need to go to school"}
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