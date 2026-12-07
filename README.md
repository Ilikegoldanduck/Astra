# Astra

Puzzle game where you have a second state, Astral. Going through the puzzle, objects and walls may change according to your state, letting you pass through or interact with it.

There's only six levels with two puzzle levels and four environmental levels at the moment. 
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

## Week 7:

More environmental updates yippe yay hip hip horray :D

Added: 
   - Levels:
      - School1: Classroom scene
      - School2: Empty classroom scene
      - Cafeteria: Cafeteria scene
   - Mute button in the GUI
   - More text effects:
      - Blackin/Blackout
      - Task changing
      - Other special interactions
   - Tasks
      - Tells you what to do
   - Dots
      - They can be useful as collectibles and as ways to guide players to where they need to go.

Updated:
   - Start4: The city is a bit more cleaner (Not finished)
   - Test: A testing map for I guess new interactables
      - Readded it and recoded it to work with the new framework using collection factories.

Fixes:
   - Fog won't flicker as much
   - Plates won't flicker as much too (turning on and off while being held by a box)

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
