local npcs = {}

local doorsIndex = 0

--Effects ig: 1. change name, 2. Shakey Shakey, 3. Change Scenes, 4. Play sound, 5. Choice thingy, 6. 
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
    [hash("/door1")] = {"Door", "My home", {4, "click"}, {3, {"start1", 2}}},
    [hash("/doors")] = {{"Door", "Not my home."}, {"Door", "It's a door."}, {"Door", "I think someone's home."}, {"Door", "Why am I checking these doors?"}, {"Door", "I need to go to school, not check thesse doors."}, {"Door", "Another door"}},
    [hash("/Trevor")] = {"Trevor", "Good morning!", "Want anything?", {5, {{"Nah"}, {"No thanks"}}}},
    [hash("/start3FlowerVase")] = {"Flowers", "They were given to Trevor by May."},
    --The wall that is Start4 
    [hash("/Apartment")] = {"Apartment", "I live here", {5, {{"Enter", {3, {"start3", 1}}}, {"Leave"}}}}, 
    [hash("/Botanica")] = {"Shop?", "I live here"},
    [hash("/end of map")] = {"Dev", "Hi! Uhhh just to let you know, the map ends here :p"},
    [hash("/School")] = {"Apartment", "I live here"}
}

function npcs.offNpc(toggle)
    local temp = offNpc
    offNpc = toggle
    
    return temp
end

function npcs.getNpcs(npc)
    if npc == hash("/doors") then
        if doorsIndex ~= #npcTable[hash("/doors")] then
            doorsIndex = doorsIndex + 1
        end
        return npcTable[npc][doorsIndex]
    else
        return npcTable[npc]
    end
end

return npcs