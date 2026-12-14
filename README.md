# Astra

Puzzle game where you have a second state, Astral. Going through the puzzle, objects and walls may change according to your state, letting you pass through or interact with them.

There's only ten levels with two puzzle levels and eight environmental levels at the moment. 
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
   - alley1 and alley2
 - Sewer Scene
   - sewer1, sewer2, and sewer3
 - Limbo (End as of right now)
   - limbo1

## Week 8:
Holyy burnout D:
Whatever, lowk this week I tried doing more puzzles but got lazy.
Uhh next week I don't know actually.

Added:
   - Levels:
      - Alley1: 
         - Just an intro sequence from Cafeteria
         - 
      - Alley2: 
         - Transition to a puzzle mechanic
         - 
      - Sewer1: 
         - Introduction to sewers map
      - Sewer2: 
         - Repetition to give players a sense of dejavu (Totally not because I was lazy :p)
         - Look to Sewers1
      - Sewer3: 
         - Another repetition
         - Look to Sewers1
         - Talk to the Rat Queen to go to Limbo/next level
      - Limbo1:
         - Basically a small gameshow
         - Dunno where I took inspiration from but I sure did have inspiration for this.

Added:
   - Following NPCS
      - They follow your movement as well as moving wherever sent to.
   - 

## Week 7:

More environmental updates yippe yay hip hip horray :D
I swear next week will have puzzle-related gameplay. :plead:

Added: 
   - Levels:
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
