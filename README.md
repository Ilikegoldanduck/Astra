# Astra

Puzzle game where you have a second state, Astral. Going through the puzzle, objects and walls may change according to your state, letting you pass through or interact with them.

There's only 20 levels with 3 puzzle levels, 13 environmental levels and 4 hybrid levels (both environmental and puzzle) at the moment. 
Bugs may occur.

Controls:
 - Movement: 
    - Arrow keys
 - Action keys:
    - 'Z' to interact
    - 'X' to dash
    - 'C' to open/close menu
    - 'Space' to switch to the Astral/Normal phase

Install Instructions:
 - Play in browser (via Itch.io)

# Spoiler stuff and week by week breakdowns (Everything below here essentially gives away the story and stuff idk):
just letting you know..

Intended path (As of right now):
 - Dream sequence
   - dream1 & dream2
 - Apartment sequence
   - start1, start2, start3 & first half of start4
 - Stopped and brought to Shop scene
   - botanica
 - Exit Shop scene and goes to School
   - start4 second half, school1 & school2
 - Cafeteria Scene
   - cafeteria
 - Alley Scene
   - alley1 & alley2 
 - Sewer Scene
   - sewer1, sewer2, and sewer3
 - Limbo
   - limbo1 & limbo2
 - Intermediate Area 
   - alley3 & apartment1
 - Minigame area (optional area)
   - minesweeper

## Week 9:
Ughhhhhh I don't want to do this anymore T^T

Added:
   - 4 Levels:
      - Limbo2:
         - Story-based level
         - Just the cult area after limbo1
      - Alley3:
         - Just text-based
         - No movement
      - Apartment1:
         - A little menu area thing
         - current end of game
         - brings you to a small minigame area with minesweeper
      - Minesweeper:
         - Just minesweeper :p
         - Uhhh in the center, there's a way to restart the level and stuff idk

Updated:
   - Visuals for Start4

That's about it this week
I don't want to do anything else :p

## Week 8:
Holyy burnout D: This week was kinda horrible work-wise.
Whatever, lowk this week I tried doing more puzzles but got lazy. I think I got to do only like half-puzzle levels.
Uhh next week I don't know actually. Maybe I'll work more on limbo and expand it. (uhh evil cult/church arc? hopefully?)

Added:
   - 6 Levels:
      - Alley1:
         - Just an intro sequence from Cafeteria.
         - You're put in the alley entrance and about to enter with Stella.
         - ![Alley with Stella saying they want to go alley-diving](image-5.png)
      - Alley2: 
         - Transition into puzzle mechanics.
         - In here, you leave Stella behind and go into the next level because she "needs to press a button" for you to pass through.
         - Two ways to complete the level:
            - Stella pressed the first button and you press the second one.
            - Stella presses the second button and the first one is a dud.
         - ![Stella telling the Player Character how fun it is to go alley-diving](image-6.png)
      - Sewer1: 
         - Introduction to sewers map.
         - Very eerie and maze-like.
         - ![Player character in the sewers, currently undergoing a cutscene](image-7.png) 
      - Sewer2: 
         - Repetition to give players a sense of dejavu (Totally not because I was lazy :p).
         - Different text to make the players realize that it's the same map but a new level.
         - Just go through the level the same.
      - Sewer3:
         - Another repetition.
         - Changed up text again just to make plaeyrs realize it's the same map with a different level.
         - Talk to the Rat Queen after attempting to go to the exit to enter Limbo(next level).
      - Limbo1:
         - Basically a small gameshow.
         - Dunno where I took inspiration from but I sure did have inspiration for this.
         - There's 6 minigames with 7 rooms:
            - The last room sends you to the next level (which woudl be test because the game would end there).
         - ![Gameshow :D](image-4.png)
   - Following NPCS
      - They'll follow your player character central position minus their movement (basically just behind the player character in the direction where they walk).
      - Also has the function of moving to a place (Ends the follow function to move to a specific location; Not to be confused with straight up ending the pathfinding which is just a toggle off).
      - Pretty simple, doing a direct path to a destination. (basically just walks in a straight line to where they have to go instead of calculating collisions and all that).
         - Probably need to change this later but right now, it's alright.
      - Also has animations for the direction in which they're walking (If I remember correctly, the priority is right, left, up and then down for animations).
         - Also includes idle animations for last input done (Just keeps the last input done/last direction and adds Idle onto it).

Updated:
   - Fixed/Cleaned up text:
      1. Fixed capitalization/made some pieces of text more readable
         - A capital z looked like an inverted S in the font I used which could confuse players playing for the first time.
      2. Added a repeat variation for longer pieces of text (excluding cutscenes)
         - Some signs would have 3+ lines which could be a hassle if the player misclicked interact on the sign rather than interacting with something else.
         - This looks to solve that issue once the player has interacted with the text once.
         - Also sometimes found that repeat text wouldn't make sense.
      3. Fixed a few pieces of grammer
         - Basically just fixed grammer on a few text pieces.
      4. Removed and added text
         - Some places had too little text while others had too much.
         - This fix looks to solve that basically. 
   - Start4:
      - While the update is sorta small, I want to slowly make the city feel more lively with the remaining asset time I have.
      - Just added more to the city asset-wise. Also added more interactions.
         - Rats, Flyers, Eviction Notice, etc..
   - Hotfix for Dream2:
      - Box portals didn't work lol

Introduced (New section to list the new items added):
   - Portals
      - Teleports you to a specific location
      - Not to be confused with Teleboxes, these guys are set to a specific location

## Week 7:

More environmental updates yippe yay hip hip horray :D
I swear next week will have puzzle-related gameplay. :plead:

Added:
   - 4 Levels:
      - School1: Classroom scene
         - Scene where you first interact with your classmates
         - Lots of text interactions
         - ![Classroom with sprites](image.png) 
      - School2: Empty classroom scene
         - A secondary scene to transition to Cafeteria
         - The exit appears around the same area where you appear in School1
         - ![Same classroom but no sprites](image-1.png)
      - Cafeteria: Cafeteria scene
         - Scene where you can interact with classmates, ending with interacting with Stella to progress the story
         - Lots of text interactions aswell
         - ![Cafeteria with sprites](image-2.png)
      - Botanica: Shop scene
         - Scene where you interact with May and obtain a myseterious potion
         - ![Shop with 8 wooden shelves](image-3.png)
   - Mute button in the GUI
      - Mutes all noise
   - More text effects:
      - Blackin/Blackout
      - Task changing
      - Other special interactions
         - Talks to the level handler
   - Tasks
      - Tells you what to do 
      - Sorta like a quest marker to show you what to do
   - Dots
      - They can be useful as collectibles and as ways to guide players to where they need to go.
      - They also send information to the handler so they can be used as puzzle mechanics

Updated:
   - Start4: The city is a bit more cleaner (Not finished)
   - Test: A testing map for I guess new interactables
      - Readded it and recoded it to work with the new framework using collection factories. (Oh the misery :musical_note:)
   - Boxes will now overlap you when you hold them
   - Signs will overlap if you're in the right position (tracks the y value and manipulates the z)
   - Levers will overlap if you're above them (same idea as signs)

Fixes:
   - Fog won't flicker as much. It flickered due the message call being slower than the fixed update (fixed it by increasing the range of error)
   - Plates won't flicker as much too (turning on and off while being held by a box) (Same fix as the fog)
   - Boxes directly on the edge of Normal Walls or Walls won't turn invisible during Astral phase
   - Fixed bug where you could see the last text box for a split second when opening a new text box
   - Fixed boxes bugging out when you pin them against the wall with a second box in between by pushing the second box away if necessary (Previously it would make the bugged box bug out for a while)
   - Fixed being able to phase through boxes when ramming into one and dropping a box (Apparently you have to teleport the player back if you want a box to be placed on them)
   - Fixed bug with footstep sounds continuing after switching collections (I'm assuming they would continue playing when switching collections as the endSound would not be sent)

## Week 6:

Basically just environmental updates (barely any gameplay)

Added:
   - SFX:
      - Footstep Sounds
         - Changes with ground material
         - There's grass, wood, and stone
      - Interaction Sounds
      - Astral Chimes Sounds
   - Levels:
      - 4 New Levels:
         - Start1: Apartment room
           <img width="777" height="587" alt="image" src="https://github.com/user-attachments/assets/d8aece6d-42e6-4dfc-b28a-9891850be19a" />
         - Start2: Hallway
           <img width="948" height="636" alt="image" src="https://github.com/user-attachments/assets/72275c09-273e-45f3-9056-424a3c3f2bc4" />
         - Start3: Apartment entrance
           <img width="956" height="638" alt="image" src="https://github.com/user-attachments/assets/5ec66211-a466-4485-892c-9845d41197c6" />
         - Start4: City (Not finished)
   - Gui has a small remake
      - Text effects added:
         - Name changing
         - Shaking
         - Moving between levels
         - Play sounds
         - Choices while talking
         - Moving the textbox
      - Typewriter effect for talking
      - Cutscenes: Just npcs without pressing 'Z' to start interaction

Fixes:
   - Teleboxes now won't clip into normal walls
   - Fix to softlocking in Non-Astral areas

Other changes:
   - Changed Astra to use collection factories rather than collection proxies

## Week 4:

Basically the tutorial things.

Puzzle mechanics:
 - Boxes: You can pick them up only in Normal
 - Plates: Only boxes can activate
 - Levers: You can toggle them on and off
 - Teleboxes: Boxes that, in Astral, allows you to teleport to its connector
 - Portals: Lets you teleport between them
 - Box Portals: Sends boxes inside to a set location
 - Button: Levers but shorter time on
 - Player Plates: Plates but they look for players instead of boxes
 - Astral Walls: Walls that you can normally pass through but you can't in Astral
 - Normal Walls: Walls that you can't normally pass through but you can in Astral
 - Walls: Self explanatory
 - Fog: Covers parts of a level unless you're in a certain region

Forms:
 - Normal:
    - In your normal form, well everything looks normal. You have no speed multi. You can interact with most puzzle mechanics
 - Astral:
    - In your astral form, everything should be purple. You will gain a 1.5x speed multi. You won't be able to interact with most puzzle mechanics.

---
