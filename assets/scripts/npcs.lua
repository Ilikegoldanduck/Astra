local npcs = {}

local npcIndex = {
    [hash("/sign1")] = 0,
    [hash("/sign2")] = 0,
    [hash("/sign3")] = 0,
    [hash("/sign6")] = 0,
    [hash("/bed")] = 0,
    [hash("/stool")] = 0,
    [hash("/wardrobe")] = 0,
    [hash("/doors")] = 0,
    [hash("/Trevor")] = 0,
    [hash("/start3FlowerVase")] = 0,
    [hash("/start4")] = 0,
    [hash("/start4foodstand")] = 0,
    [hash("/start4flyer")] = 0,
    [hash("/start4vendor")] = 0,
    [hash("/BotanicaTaskBoard")] = 0,
    [hash("/BotanicaObject")] = 0,
    [hash("/BotanicaObject1")] = 0,
    [hash("/BotanicaObject2")] = 0,
    [hash("/BotanicaObject3")] = 0,
    [hash("/BotanicaObject4")] = 0,
    [hash("/BotanicaObject6")] = 0,
    [hash("/BotanicaObject7")] = 0,
    [hash("/May")] = 0,
    [hash("/Botanica")] = 0,
    [hash("/SeatA1")] = 0,
    [hash("/SeatA2")] = 0,
    [hash("/SeatA4")] = 0,
    [hash("/SeatB")] = 0, 
    [hash("/SeatB2")] = 0, 
    [hash("/SeatB3")] = 0,
    [hash("/SeatC")] = 0,
    [hash("/SeatC1")] = 0,
    [hash("/SeatC2")] = 0,
    [hash("/SeatC3")] = 0,
    [hash("/SeatC4")] = 0,
    [hash("/TeacherSeat")] = 0,
    [hash("/CafeteriaDrew")] = 0,
    [hash("/CafeteriaPeony")] = 0,
    [hash("/CafeteriaEtnal")] = 0,
    [hash("/CafeteriaHemo")] = 0, 
    [hash("/CafeteriaCoy")] = 0,
    [hash("/CafeteriaKarn")] = 0, 
    [hash("/CafeteriaOzz")] = 0,
    [hash("/CafeteriaFrost")] = 0,
    [hash("/CafeteriaGale")] = 0,
    [hash("/start4doors")] = 0,
    [hash("/start4trash")] = 0,
    [hash("/start4market")] = 0,
    [hash("/alleyButtonVar1")] = 0,
    [hash("/alleyGenerator")] = 0,
    [hash("/sewer1Mattress")] = 0,
    [hash("/sewer2Mattress")] = 0,
    [hash("/sewer3Mattress")] = 0,
    [hash("/limbo1Sign")] = 0,
    [hash("/limbo1Sign1")] = 0,
    [hash("/limbo2Bench")] = 0,
    [hash("/apartment1Desk")] = 0
}

--Effects ig: 1. change name, 2. Shakey Shakey, 3. Change Scenes, 4. Play sound, 5. Choice thingy, 6. Moving textbox up and down because silly, 7. Change task, 8. Special Interaction, 9. Blackout/Blackin (true = blackout and vice versa), 10. Special GUI interactions (named)
local npcTable = {

    --Dream Sequence
    [hash("/dream1")] = {"Sign", "Hi! You should press \'z\' to open the next line of text.", "You should also press \"z\" \nto talk/interact with things!", {1, "Me"}, "What is this?", "The heck?", {1, "That voice in my head"}, {2, 5}, "Oooeoooeoo, I'm a voice in your head", {2, 5}, "You should use... your arrow keys to move...", {2, 5}, "You... should also like..... use your arrow keys\nwhen making choices.........\nooeoeoe", {7, "Complete the puzzles"}, {5, {{"Yes I understand!"}, {"No i understand!"}}}},
    [hash("/sign1")] = {{"Sign", "Did you know, \"z\" can be used to interact with puzzle objects?", "Try it out on those levers behind you!"}, {"Sign", "\"z\" to interact with objects."}},
    [hash("/sign2")] = {{"Sign", "Press \"z\" to pick up these boxes.\nPress \"z\" again to place them down.\nPlace them on these plates!", "They'll open up the wall."}, {"Sign", "\"z\" to pick up and drop boxes!"}},
    [hash("/sign3")] = {{"Sign", "Press \"Space\" to open a new perspective!", "This is called \"Astral\".\nIt'll be useful in later puzzles."}, {"Sign", "Reminder: Press \"Space\" to open a new perspective."}},
    [hash("/sign4")] = {"Sign", "Hi! Sorry sorry didn't finish the level yet..", "You should use Astral and then look at the boxes.", "I'll probably show up later in the puzzle!\nSee ya then!"},
    [hash("/sign5")] = {"Sign", "Hi! Once again!", "Remember what we did with Astral?", "I hope you did!\nThis puzzle has sorta the same concept. :p", "Just remember to do the other room before you go too far!"},
    [hash("/sign6")] = {{"Sign", "Just a rant but why my konjac snack stinky. :("}, {"Sign", "Yes. You heard that right."}},
    --Start 1-3 Sequence 
    [hash("/start1")] = {"Alarm", {2, 5}, "*Ring! Ring! Ringgg!!!*", {1, "Me"}, {7, "Go to school."}, "Oh shoot, it's already 7:30, I have to go to school."},
    [hash("/bed")] = {{"Me", "I sleep there."}, {"Me", "Not now. I have school."}, {"Me", "A few more seconds won't hurt...", {9, true}, "ZZZzzz", "ZZZzzzzz", {9, false}, "Oh no! Gotta run.\nI took too long of a nap!"}, {"Me", "Never again."}},
    [hash("/stool")] = {{"Me", "Uncomfortable."}, {"Me", "It hurts to sit on."}, {"Me", "No."}}, 
    [hash("/wardrobe")] = {{"Me", "I only own purple."}, {"Me", "I mean.. I guess I can change.", {2, 10}, {6}, "Woosh there done happy?"}, {"Me", "No more clean clothes."}},
    [hash("/door1")] = {"Me", "My home.", "Should I go inside?", {5, {{"Enter", {3, {"start1", 1}}}, {"Stay"}}}},
    [hash("/doors")] = {{"Me", "Not my home."}, {"Me", "It's a door."}, {"Me", "I think no one's home."}, {"Me", "Why am I checking these doors?"}, {"Me", "I need to go to school, not check these doors."}, {"Me", "Another door"}},
    [hash("/Trevor")] = {{"Trevor", "Good morning!", "Want anything?", {5, {{"Nah"}, {"No thanks"}}}}, {"Trevor", "Can you believe it?", "You're still the only customer in here.", "Business sucks nowadays."}, {"Trevor", "Don't you have to go?", "See you later!"}, {"Trevor", "Go! Shoo!\n(Kids these days)"}},
    [hash("/start3FlowerVase")] = {{"Me", "They were given to Trevor by May."}, {"Me", "So pretty..."}},
    
    --The wall that is Start4 (Still not going to finish lol) 
    [hash("/Apartment")] = {"Apartment", "I live here", {5, {{"Enter", {3, {"start3", 1}}}, {"Leave"}}}},
    [hash("/Botanica")] = {{"May's Shop", "Enter?", {5, {{"Yeah", {8}}, {"Maybe later."}}}}, {"May's Shop", "Enter?", {5, {{"Yeah", {8}}, {"Maybe later."}}}}},
    [hash("/BotanicaTaskBoard")] = {{"Me", "Oh wait! Thats May's shop!", {7, "Go inside May's shop"}, "I should take a visit!", {8}}, {"Me", "I have to say \"hi\" to May first.", {8}}},
    [hash("/School")] = {"Me", "That's school", "Enter?", {5, {{"Yeah", {3, {"school1"}}}, {"Maybe later."}}}},
    [hash("/start4")] = {{"", {7, "Follow the dots!"}}, {"", {1, ""}}},
    [hash("/start4doors")] = {{"Me", "It's a door.", "I don't think I'm supposed to go in there."}, {"Me", "Not too sure about it still.."}, {"Me", "Not halloween yet."}, {"Me", "I have to go to school!\nNot check doors out."}},
    [hash("/start4trash")] = {{"Me", "Not that desperate right now."}, {"Me", "It's literally just trash"}, {"Me", "No."}},
    [hash("/start4market")] = {{"Merchant", "Hi!!", "Do you want some goods?", "We sells lots!!!", {1, "Me"}, "I'm good."}, {"Me", "Not now.. No time for that."}},
    [hash("/start4flyer")] = {{"Me", "Wow... These flyers are like very interesting!"}, {"Me", "Mhm! Mhm!!\nThat's so true.."}, {"Me", "I have to stop looking at these actually.."}},
    [hash("/start4rats")] = {"Rats", "*squeak squeak*", {1, "Me"}, "aww so cute!"}, 
    [hash("/start4vendor")] = {{"Mysterious Vendor", "Hi!\nWant goods?", {1, "Me"}, "No thanks!"}, {"Mysterious Vender", "I'm always here if you change your mind...", {1, "Me"}, "Yeah.. No. I'm good.", {1, "Mysterious Vender"}, "Whatever you say."}, {"Me", "Weirdo."}}, 
    [hash("/start4foodstand")] = {{"Food Stand", "Hi!\nI'm selling breakfast!\nWant anything? Free of course!", {1, "Me"}, "Bagel please!", {1, "Food Stand"}, "One bagel. Coming up!", {1, "Me"}, "Thanks!"}, {"Food Stand", "Have a good breakfast!"}}, 
    [hash("/start4evictionNotice")] = {"Note", "You're short on rent.\nPlease vacate this building immediately.", {1, "Me"}, "Poor guys."},

    --Botanica
    [hash("/May")] = {{"May", "Hi :D", {7, "Walk around and check out the shop!\nTalk to May when you're done!"}, "Hruu! It's been a while since I last saw you!\nI actually got new things!\nYou should check them out!"}, {"May", "Hi! I do have something for you...\nLet me find it....", ".................", "Here! It's a special elixer! \nDrink it when you want", {1, "Me"}, "I... have a bad feeling about this.", {1, "May"}, {7, "Go to school"}, {8}, "Oh yeah! Isn't it already time for you to go to school?\nYou should go right now!\nBye!!!"}, {"May", "What are you doing? Go to school!"}},
    [hash("/BotanicaObject")] = {{"Fish gill soup", "5 minutes underwater! Only 5 gold!", "Why would I even buy this? \nThere isn't any water anyways."}, {"Me", "Don't want it!"}},
    [hash("/BotanicaObject1")] = {{"Dragon's breath", "Breathe out fire! 10 gold!!", {1, "Me"}, "I think that's a fire hazard."}, {"Me", "Not interested!"}},
    [hash("/BotanicaObject2")] = {{"Sleep liquid", "Instant sleep medicine. 3 gold!", {1, "Me"}, "I mean... I might think about it.."}, {"Me", "Maybe.."}},
    [hash("/BotanicaObject3")] = {{"Ectoplasm Essence", "Evasion! Dodge anything! 200 gold!", {1, "Me"}, "Why is this so expensive???"}, {"Me", "Nope!"}},
    [hash("/BotanicaObject4")] = {{"Bottled dirt", "Pocket earth! Pour out the earth. 40 gold", {1, "Me"}, "Isn't this just dirt in a bottle?\nIs she scamming people now?"}, {"Me", "I'm good."}},
    [hash("/BotanicaObject5")] = {"Me", "Nothing's here"},
    [hash("/BotanicaObject6")] = {{"Unidentified goop", "I honestly don't even know", {1, "Me"}, "Why is th- Why am I even asking"}, {"Me", "Not even going to look at it."}},
    [hash("/BotanicaObject7")] = {{"Replacement fertilizer", "Roots! Fertilizer for your crops! 50 gold!", {1, "Me"}, "I don't even want to touch this."}, {"Me", "Not for me."}},
    [hash("/Botanica Exit Disable")] = {"Me", "I still need to talk to May!", {8}}, 
    [hash("/Botanica Exit Enable")] = {"Me", "Leave?", {5, {{"Yes", {3, {"start4", 1}}}, {"No"}}}},
    
    --School time
    [hash("/schoolCutscene")] = {"Me", "It's a new semester.", {7, "Find your seat\nOptional: Talk to your classmates"}, "I should find my seat.\nMaybe also talk to a few classmates."},
    [hash("/SeatA")] =  {"Me", "They're probably not here."},
    [hash("/SeatA1")] = {{"Gale", "I don't want to be here.", "The teacher teaches nothing important."}, {"Gale", "I swear if he talks about water magic one more time...", "He knows I use wind magic,\nI talk to him every day."}},
    [hash("/SeatA2")] = {{"Drew", "Heya.", "Please don't talk to your friend in class.\nIt's distracting for me.", "I can't hear the teacher and I can't pay attention", {1, "Me"}, "Deal with it", {1, "Drew"}, "Wh- That's not what you're supposed to say."}, {"Drew", "Please... Just one class...."}},
    [hash("/SeatA3")] = {"Me", "Should I sit down?", {5, {{"Yeah", {8}}, {"No"}}}}, 
    [hash("/SeatA4")] = {{"Peony", "Oh hi! You sit right behind me right?"}, {"Peony", "You know that one flower shop near here?", "I like watching the flowers grow there."}, {"Peony", "One day, I want to become a botanist like May."}},
    [hash("/SeatB")] =  {{"Gabe", "Why did the teacher put me in the back.", "He knows I have bad eyesight."}, {"Gabe", "I think the teacher hates me."}},
    [hash("/SeatB1")] = {"Sonia", "*ZZZzzz*", {1, "Me"}, "I think she's asleep."},
    [hash("/SeatB2")] = {{"Stella", "Hey! Wanna hang out during lunch?", {1, "Me"}, "Yeah. I would love to.", {1, "Stella"}, "Cool!"}, {"Stella", "Can't wait till lunch!!"}},
    [hash("/SeatB3")] = {{"Etnal", "It's so cold here and outside..", {1, "Me"}, "It's spring..", {1, "Etnal"}, "Exactly."}, {"Etnal", "Someone add a heater, please."}},
    [hash("/SeatB4")] = {"Hemo", "Oh.. I'm bleeding again.."},
    [hash("/SeatC")] =  {{"Zeph", "I don't want to be here.", "It's so boringgg", "Get. Me. Out."}, {"Zeph", "Ughhhh this sucks"}},
    [hash("/SeatC1")] = {{"Karn", "Sonia's always sleeping.", "I don't know why but it pisses me off"}, {"Karn", "Too peaceful"}},
    [hash("/SeatC2")] = {{"Ozz", "I forgot to do my homework.", "Is my grade going to tank?\nOh no.."}, {"Ozz", "*scribbles intensely*"}},
    [hash("/SeatC3")] = {{"Frost", "How do you stand his heat?", {1, "Me"}, "I just keep the window open", {1, "Frost"}, "Whatever, this teacher sucks.\nPutting me next to that guy..."}, {"Frost", "Just gotta deal with him for a few more weeks..."}},
    [hash("/SeatC4")] = {{"Coy", "Ah! Wh-", {1, "Me"}, "Hi.", {1, "Coy"}, "You scared me! Hi.", "Why did the teacher put me so close to the board"}, {"Coy", "Don't sneak up on me like that next time."}},
    [hash("/TeacherSeat")] = {{"Teacher", "What is it now?", "Homework extensions? Yeah done whatever.\nI don't even grade homeworks anyways.", {1, "Me"}, "Jeez so rude.."}, {"Teacher", "Just shut up and sit down already."}},
    
    --Class 
    [hash("/schoolCutscene2")] = {"Teacher", {9, true}, "Alright class...", "Welcome back to the basics of magic.", "Today we'll be looking back at water magic.", {1, "Gale"}, "Ugh", {1, "Teacher"}, "Water is a precious resource nowadays \nas it only comes from magic.", "In the past, no one created water as it was abundant.", "Now, new formulas are created everyday.", "Let's start with the first formula...", {1, "Stella"}, "*psst*", "Hey, I'm bored.", {1, "Me"}, "Me too.", {1, "Drew"}, "Hey, the teacher's talking.", {1, "Me"}, "Deal with it.", "Anyways, did you know May gave me this potion?", {1, "Stella"}, "Ooh you should show me later!", {1, "Me"}, "Mhm! During lunch!", {1, "Teacher"}, "...and that's the first water formula.", {3, {"school2"}}, {9, false}, "Class's over!\nWe'll go over the second formula after lunch.", {1, "Me"}, {7, "Enter the Cafeteria."}, "Well it's lunch time now."},
    [hash("/school2Exit")] = {"School Cafeteria", "Enter?", {5, {{"Yeah.", {3, {"cafeteria"}}}, {"Not right now."}}}},
    
    --Cafeteria
    [hash("/CafeteriaCutscene")] =  {"Me", "I should sit with Stella.", {7, "Talk to Stella"}, "I promised to eat lunch with her."},
    [hash("/CafeteriaGale")] =   {{"Gale", "I did not learn anything."}, {"Gale", "Just let me stay home."}},
    [hash("/CafeteriaDrew")] =   {{"Drew", "I could NOT hear the teacher over you guys.", {1, "Me"}, "Get better!"}, {"Drew", "Do you even care?"}},
    [hash("/CafeteriaPeony")] =  {{"Peony", "Oh, so that's why the potions are so expensive.", "Flowers must be expensive to grow for May."}, {"Peony", "I want to apprentice there so badly."}},
    [hash("/CafeteriaGabe")] =   {"Gabe", "What was he writing on the board?", "Ugh, what's the point of coming to school anyways?"},
    [hash("/CafeteriaSonia")] =  {"Sonia", "*ZZZzzz*", {1, "Me"}, "How is she still asleep?"},
    [hash("/CafeteriaEtnal")] =  {{"Etnal", "Stillll colddd.", "At least this pizza's hot"}, {"Etnal", "Pizza makes anything feel good."}},
    [hash("/CafeteriaHemo")] =   {{"Hemo", "I need a bandaid I think."}, {"Hemo", "Can't believe they don't have a nurse here."}},
    [hash("/CafeteriaKarn")] =   {{"Karn", "How is Sonia still sleeping??"}, {"Karn", "Do you think she gets enough sleep at night?"}},
    [hash("/CafeteriaOzz")] =    {{"Ozz", "Gotta do my homework quick.", "No time for eating"}, {"Ozz", {1, ""}}},
    [hash("/CafeteriaFrost")] =  {{"Frost", "Finally done. Now I can take in the breeze."}, {"Frost", "Ahhh... Just the best."}},
    [hash("/CafeteriaCoy")] =    {{"Coy", "H-hi.. Can you please leave me alone...", "I just want to eat lunch.."}, {"Coy", "..."}},
    [hash("/CafeteriaStella")] = {"Stella", "Okay, let's see that potion.", "Ooh... it's so..... black.\nIs it sparkling?", "I don't know... you should drink it!\nI mean May did give you it.", {1, "Me"}, "I really do have a bad feeling about this...", {1, "Stella"}, "What's the worst that can happen?", "You explode?", {1, "Me"}, "Yeah.", {1, "Stella"}, "Come onnn. You know she won't do that.", "She wouldn't hurt her own daughter like that..", {1, "Me"}, "ugh whatever here goes", {9, true}, {1, ""}, ".........", "..................", "....................", {9, false}, {1, "Stella"}, "So, did anything happen?", {1, "Me"}, "No.", {1, "Stella"}, "Aw, bummer.", {8}},
    [hash("/CafeteriaCutscene2")] = {"Bell", {2, 5}, "*Ring! Ringgg!!!*", {9, true}, {1, "Teacher"}, "Alright, lunch is over!\nGet to class", {1, "Stella"}, "Want to meet up after school?", {1, "Me"}, "Yeah, would love to.", {3, {"alley1"}}},
    
    --Alley1
    [hash("/alley1Cutscene")] = {"Stella", "Hii!!\nUhh I just wanted your help with something...", "Just wanted to go alley-diving.", {1, "Me"}, "Isn't this place like really dangerous though?", {1, "Stella"}, "Ehh, nothing a little adrenaline can't fix.\nYou know what I mean!", {7, "Explore!\nBecause it's fun!!\n(Apparently)"}},
    [hash("/alleyStella1")] = {"Stella", "Scared?"},
    [hash("/alleyBucket")] = {"Me", "There's stlll water in it."},
    [hash("/alleyPot")] = {"Me", "Still growing..."},
    [hash("/alleyChair")] = {"Me", "Looks stiff."},
    [hash("/alleyTable")] = {"Me", "Probably broken."},
    [hash("/alleyTrash")] = {"Me", "Left here."},
    [hash("/alleyToilet")] = {"Me", {10, "Nausea"}, "Stinky."},
    [hash("/alleyShadows1")] = {"Stella", "Do you see that?", {1, "Me"}, "No...", {1, "Stella"}, "Okay well obviously", "I meant, do you see the darkness?", {1, "Me"}, "I don't want to go down there...", {1, "Stella"}, "Well too bad!", {3, {"alley2"}}},
    
    --Alley2 
    [hash("/alley2Cutscene")] = {"Stella", "See how fun it is?", "So exciting!", {1, "Me"}, "I... don't like this"}, 
    [hash("/alleyStella2")] = {"Stella", "These places are nice.", "I love exploring the dark."}, 
    [hash("/alleyRathole")] = {"Rats", "*squeak squeak*"},
    [hash("/alleyButtonVar1")] = {{"Stella", "Hmm... Weird.", "I never saw this here before.", "I'll press it!", {8}, {4, "click"}, "Maybe there's another one nearby.", {7, "Find the other button!"}}, {"Stella", "You got this!"}},
    [hash("/alleyButtonVar2")] = {"Me", {4, "click"}, "I don't think that button works."},
    [hash("/alleyButton1Var1")] = {"Me", {2, 4}, {4, "click"}, "That's the other button.", {8}},
    [hash("/alleyButton1Var2")] = {"Me", "That's a button.", {1, "Stella"}, {8}, "I'll press it!", {2, 4}, {4, "click"}, "I think that did something!"},
    [hash("/alleyPuddle")] = {"Puddle", "*splish splash*"},
    [hash("/alleyGateVar1")] = {"Me", "Locked.", "Well at least the button's right next to it.", {8}, {2, 4}, {4, "click"}, "Clicked it.\nI think that did something..?", {1, "Stella"}, "Go without me!", "Go in that gate!\nI'll hold this button for you.", "Tell me how it goes!", {1, "Me"}, "I don't even want to go...", {3, {"sewer1"}}},
    [hash("/alleyGateVar2")] = {"Me", "Locked.", "Well there's a button right next to it.", {1, "Stella"}, {8}, "I'll press it!", {2, 4}, {4, "click"}, "Something happened!", "Go in that gate!\nI'll hold this button for you.", "Tell me how it goes!", {1, "Me"}, "I don't even want to go...", {3, {"sewer1"}}},
    [hash("/alleyGenerator")] = {{"Generator", {2, 4}, "*whirr whirr*", {1, "Me"}, "That sure is a generator..."}, {"Generator", {2, 2}, "*spurt*", {1, "Me"}, "Did it just die?"}, {"Me", "Generator died."}},
    [hash("/alleyShadows2")] = {"Stella", "Go without me!", "I'll hold this button for you.", {1, "Me"}, "Wuh", {1, "Stella"}, "Just tell me how it goes!", {1, "Me"}, "I don't even want to go...", {3, {"sewer1"}}},

    --Sewer1 
    [hash("/sewer1Cutscene")] = {"Me", "No wonder this is locked...", "So stinky.", "Whatever, still gotta explore", {7, "Explore the sewers!"}},
    [hash("/sewer1Mattress")] = {{"Me", "I shouldn't lay on that..."}, {"Me", "Why is this even here?"}, {"Me", "Better question, why is it so small?"}},
    [hash("/sewer1Chair")] = {"Me", "Looks stiff.", "They need to make better chairs actually."},
    [hash("/sewer1Rats")] = {"Rats", "*squeak squeak*", {1, "Me"}, "Aww, so cute!"},
    [hash("/sewer1Exit")] = {"Me", "I guess I'll just go in.", {3, {"sewer2"}}},
    [hash("/sewer1Gate")] = {"Me", "I think this opens after I put a box on the plate."},
    [hash("/sewer1Cake")] = {"Me", "Cake?", {1, "Cake..?"}, "Boo!", "Ha! gottem!", {8}, {1, "Me"}, "What..."},
    [hash("/sewer1RatQueen")] = {"Rat Queen", {2, 2}, "*squeak squeak* (but loud)", {1, "Me"}, "Aww, so cute!"},
    [hash("/sewer1Ball")] = {"Me", "I don't want to touch it."},

    --Sewer2
    [hash("/sewer2Cutscene")] = {"Me", "Woah... Who knew.", "More. Tunnels.", {7, "Explore the sewers!.."}},
    [hash("/sewer2Mattress")] = {{"Me", "Is that the same mattress?"}, {"Me", "It looks exactly the same"}, {"Me", "I'm not going insane am I?"}},
    [hash("/sewer2Chair")] = {"Me", "Same chair.", "How does it look even stiffer actually."},
    [hash("/sewer2Rats")] = {"Rats", "*squeak squeak*", {1, "Me"}, "Still cute!"},
    [hash("/sewer2Gate")] = {"Me", "I think this plate also needs a box."},
    [hash("/sewer2Cake")] = {"Me", "Cake?", {1, "Cake..?"}, "Boo!", "Ha! gottem!", {8}, {1, "Me"}, "Wait, I've seen that..."},
    [hash("/sewer2RatQueen")] = {"Rat Queen", {2, 2}, "*squeak squeak* (but loud)", {1, "Me"}, "Even cuter!"},
    [hash("/sewer2Ball")] = {"Me", "Still don't want to touch it."},
    [hash("/sewer2Exit")] = {"Me", "Why did this place seem familiar...", {3, {"sewer3"}}},

    --Sewer3
    [hash("/sewer3Cutscene")] = {"Me", "I swear I've seen this place before", "I swear...", {7, "Explore the sewers!...."}},
    [hash("/sewer3Mattress")] = {{"Me", "???"}, {"Me", "It looks exactly the same."}, {"Me", "What..."}},
    [hash("/sewer3Chair")] = {"Me", "Still the same chair.", "Even more stiffer actually."},
    [hash("/sewer3Rats")] = {"Rats", "*squeak squeak*", {1, "Me"}, "Cute!!\nAs always!"},
    [hash("/sewer3Gate")] = {"Me", "Another box.."},
    [hash("/sewer3Cake")] = {"Me", "Cake?", {1, "Cake..?"}, "Boo!", "Ha! gottem!", {1, "Me"}, "Wait no you did that three times", {8}},
    [hash("/sewer3RatQueen")] = {"Rat Queen", {2, 2}, "*squeak squeak* (but loud)", {1, "Me"}, "Cute!!!!"},
    [hash("/sewer3Ball")] = {"Me", "Still not touching it."},
    [hash("/sewer3Exit")] = {"Me", "No. There has to be another way.", "*squeak squeak*", {1, "Me"}, "I think that came from the left...", {8}},
    [hash("/sewer3RatsEvil")] = {"Rats", "*squeak squeak*\n(talk to the queen)", {1, "Me"}, "Oh okay!\nI think I understand you!"},
    [hash("/sewer3RatQueenEvil")] = {"Rat Queen", {2, 5}, "*squeak! squeak!*\n(Mwahahaha!!)\n[Evil laugh]", {2, 5}, "*squeak! squeak!!\n(I'm \"Evil\" Rat Queen)", {1, "\"Evil\" Rat Queen"}, {2, 5}, "*squeak! squeak!! squeak!!!\n(I sentence you to do my very evil puzzles!!!)", {1, "Me"}, "Wha-", {3, {"limbo1"}}},

    --Limbo1
    [hash("/limbo1Cutscene")] = {"Me", "What was that?", "Where am I?", "Cells?", {7, "Talk to the sign."}},
    [hash("/limbo1Sign")] = {{"Sign", "Oh hi!\nWelcome back!!\nUhhh... Oh shoot where's my script...", "Wait I'm just a sign!", "Ummm so!\nYou see these portals?", "Go into one and you pop out another!", "That's really it.\nHave fun!", {7, "Talk to the next sign!"}}, {"Sign", "Hi!"}},
    [hash("/limbo1Sign1")] = {{"Sign", "Okay okay, welcome to my gameshow!", "Basically. We. Have. Items!!!", "Sparkles please.", "I SAID SPARKLES PLEASE!!", {2, 10}, "Anyways!", "All YOU have to do is answer correctly!", "That's it!!", "There's 6 or 7 levels.\n(Heh, get it?)", "Let's get the audience to laugh!\nPlay the laugh track!", "I SAID PLAY THE LAUGH TRACK", "Oh we don't have that?\nWELL GET IT NEXT TIME.", "Sorry\nHave fun!", {7, "Play the minigame I guess..?"}}, {"Sign", "You got this!", "We believe in you!!!\n(Five dollars she fails again!)"}},
    [hash("/limbo1Ad1")] = {"Advertisement", "Hydrating. Refreshing.\nTakes your mind away.\nOnly 50 gold per drink.", {1, "Me"}, "Expensive."},
    [hash("/limbo1Sign2")] = {"Sign", "I think it is water :D"},
    [hash("/limbo1Sign3")] = {"Sign", "Maybe Guava Juice?"},
    [hash("/limbo1Ad2")] = {"Advertisement", "Premium. Juicy.\nGrown with love\nOnly 25 gold per leaf.", {1, "Me"}, "It's been so long since I've seen one of those."},
    [hash("/limbo1Sign4")] = {"Sign", "Hmm... Maybe oranges?"},
    [hash("/limbo1Sign5")] = {"Sign", "Lettuce? Perhaps?"},
    [hash("/limbo1Ad3")] = {"Advertisement", "Grade A Meat.\nFreshly Cut Beef\n40 cuts a slab", {1, "Me"}, "Weren't they extinct 50 years ago?"},
    [hash("/limbo1Sign6")] = {"Sign", "Ooh ooh! Beef!!"},
    [hash("/limbo1Sign7")] = {"Sign", "Err lamb..?"},
    [hash("/limbo1Ad4")] = {"Advertisement", "Want somewhere peaceful?\nSomewhere to rest after a long day?\nVisit the park! Near you today!", {1, "Me"}, "They got removed for more houses."},
    [hash("/limbo1Sign8")] = {"Sign", "Probably a park.\nI doubt myself tho.."},
    [hash("/limbo1Sign9")] = {"Sign", "A beach!!! :D"},
    [hash("/limbo1Ad5")] = {"Advertisement", "Search the mysteries of the world.\nReach a world of new understanding,\nJoin Magia Academy, (500 gold signup fee)", {1, "Me"}, "What a scam.\nThey only have party kids there."},
    [hash("/limbo1Sign10")] = {"Sign", "Learn...\nI think it's a library"},
    [hash("/limbo1Sign11")] = {"Sign", "School!!~"},
    [hash("/limbo1Ad6")] = {"Advertisement", "Help needed.\nExplore past the border.\nReach the next world.", {1, "Me"}, "I heard they died."},
    [hash("/limbo1Sign12")] = {"Sign", "Exploration? I think!"},
    [hash("/limbo1Sign13")] = {"Sign", "Home ^^"},
    [hash("/limbo1Ad7")] = {"Advertisement", "Royal Treasury.\nDevote yourself to royalty.\nCoins that outnumber stars.", {1, "Me"}, "Royalty? That sounds 300 some years ago.."},
    [hash("/limbo1Sign14")] = {"Sign", "Dreams *sparkles*"},
    [hash("/limbo1Sign15")] = {"Sign", "Uhhh I don't know...\nMaybe money."},
    [hash("/limbo1Ad8")] = {"Advertisement", "Come with us.\nDevote to the cause.\nJoin us in the next world.", {1, "Me"}, "Woah.. A cult?", {3, {"limbo2"}}},
    [hash("/limbo1Sign16")] = {"Sign", "I don't know man.\nRead the advertisement."}, 
    [hash("/limbo1Sign17")] = {"Sign", "I don't know either."},

    --Limbo2: Gonna be some type of cult room area
    [hash("/limbo2Cutscene")] = {"Me", "Where am I? What happened?", "Wait... I think I saw this place before...", "Have I?", {7, "Explore the place."}},
    [hash("/limbo2Bench")] = {{"Me", "These seem just as uncomfortable as those seats.", "They might be more uncomfortable...", "How do people manage this?"}, {"Me", "Goes on forever...", "Does it ever end?"}},
    [hash("/limbo2Circle")] = {"Me", "Scary.", "Is that real blood?", "I don't like this..."},
    [hash("/limbo2Coffin")] = {"Me", "Are there dead bodies in here?"},
    [hash("/limbo2Man")] = {"Me", "Who are you?", "???", {3, {"alley3"}}},

    --Alley3: Basically that whole limbo/sewer sequence was just a dream where the freaking player character passes out. They wake up inside the alley where Stella's just standing over them
    [hash("/alley3Cutscene")] = {"Stella", "Hey, sleepyhead.\nAre you okay?", {1, "Me"}, "Wha- Where am I?", {1, "Stella"}, "You just fell asleep.\nDid anything happen?", "Was it the potion?\nWhatever it is, you better get home.", {1, "Me"}, "Right...", {3, {"apartment1"}}},

    --Apartment1: Uhh forced to go here right after Alley3 due to me being lazy :3
    --I think over here, I'll probably just have like some type of idk reintroduction to Astral and fixing a few stuff perhaps.
    [hash("/apartment1Cutscene")] = {"Me", {10, hash("Nausea")}, "My head hurts...", {7, "Go sleep."}},
    [hash("/apartment1Bed")] = {"Me", "I need this."},
    [hash("/apartment1Desk")] = {{"Me", "Not now.\nI don't want to do more work."}, {"Me", "No"}, {"Me", "You know what? Fine.", {3, {"minesweeper"}}}, {"Me", "Done."}},
    [hash("/apartment1Wardrobe")] = {"Me", "Too tired."},
    [hash("/apartment1Stool")] = {"Me", "Ugh. No."},

    --Minesweeper: I'm like so tired I don't want to do more story-related actions please get me out of here :sob:
    --I want to do something newww but I've already commited T^T
    [hash("/minesweeperCutscene")] = {{"Me", "Wh- Okay what.", {1, "Flaggyflagger"}, "Hi! Welcome welcome.", "This is a... minesweeper game!", "We do minesweeper things here.", "Have fun!!"}, {"Flaggyflagger", "Welcome back!"}},
	[hash("/minesweeperGiveup")] = {"Flaggyflagger", "Give up?", {5, {{"Yeah", {3, {"apartment1"}}}, {"Maybe later."}}}},
	[hash("/minesweeperCongrats")] = {"Flaggyflagger", "Congrats on the win!", "Restart?", {5, {{"Yeah", {8}}, {"Maybe later."}}}},
	[hash("/minesweeperNOTCongrats")] = {"Flaggyflagger", "NO congrats on the loss.", "Restart?", {5, {{"Yeah", {8}}, {"Maybe later."}}}},
    [hash("/minesweeperMine")] = {"Flaggyflagger", {5, {{"Flag", {8}}, {"Reveal"}}}, {8}} 
}

function npcs.offNpc(toggle)
    local temp = offNpc
    offNpc = toggle
    
    return temp
end

function npcs.getNpcs(npc)
    if npcIndex[npc] then
        if npcIndex[npc] ~= #npcTable[npc] then
            npcIndex[npc] = npcIndex[npc] + 1
        end
        return npcTable[npc][npcIndex[npc]]
    else
        return npcTable[npc]
    end
end

function npcs.getNpcsIndex(npc)
    return npcIndex[npc] or 0
end

return npcs